
#define FUNDS_OK(i) (accounts[i].balance >= 0 && accounts[i].reserved >= 0 && \
                     accounts[i].reserved <= accounts[i].balance)

ltl funds_ok { [] (FUNDS_OK(0) && FUNDS_OK(1) && FUNDS_OK(2) && FUNDS_OK(3) &&
                   FUNDS_OK(4) && FUNDS_OK(5) && FUNDS_OK(6)) }

ltl cash_ok { [] (atm_cash[0] >= 0 && reserved_cash[0] >= 0 &&
                  reserved_cash[0] <= atm_cash[0] &&
                  atm_cash[1] >= 0 && reserved_cash[1] >= 0 &&
                  reserved_cash[1] <= atm_cash[1]) }

chan reserve_cash        = [0] of { byte, byte, byte, int };
chan transaction_reserve = [0] of { byte, byte, byte, int };

/* VALID yes: reserve acc funds -> reserve atm cash yes: transaction reserve yes: committed, atm dispenses 
                                                                             no: release both reservations 
                                                    no: release acc funds
         no: REJECTED*/

proctype reserve_account_funds() {
    byte tx, acc_id, atm_id;
    int amount;
    bool success;
    
    do
    :: pending_request ? tx, acc_id, atm_id, amount ->
        atomic {
            if
            :: amount <= accounts[acc_id].balance - accounts[acc_id].reserved ->
                accounts[acc_id].reserved = accounts[acc_id].reserved + amount;
                success = true;
            :: else ->
                transactions[tx].status = REJECTED;
                transactions[tx].reason = INSUFFICIENT_FUNDS;
                success = false;
            fi
        };

        if
        :: success -> reserve_cash ! tx , acc_id, atm_id, amount;
        :: else -> skip
        fi
    od
}


proctype reserve_ATM_cash() {
    byte tx, acc_id, atm_id;
    int amount;
    bool success;
    do
    :: reserve_cash ? tx, acc_id, atm_id, amount ->
        atomic {
            if
            :: amount <= atm_cash[atm_id] - reserved_cash[atm_id] ->
                reserved_cash[atm_id] = reserved_cash[atm_id] + amount;
                transactions[tx].status = RESERVED;
                success = true;
            :: else -> 
                accounts[acc_id].reserved = accounts[acc_id].reserved - amount;
                transactions[tx].status = REJECTED;
                transactions[tx].reason = INSUFFICIENT_CASH;
                success = false;
            fi
        };

        if
        :: success -> transaction_reserve ! tx , acc_id, atm_id, amount;
        :: else -> skip
        fi
    od
}

proctype commit_transaction() {
    byte tx, acc_id, atm_id;
    int amount;
    do
    :: transaction_reserve ? tx, acc_id, atm_id, amount ->
        atomic {
            if  
            :: atomic{ 
                accounts[acc_id].balance = accounts[acc_id].balance - amount;
                accounts[acc_id].reserved = accounts[acc_id].reserved - amount;
                atm_cash[atm_id] = atm_cash[atm_id] - amount;
                reserved_cash[atm_id] = reserved_cash[atm_id] - amount;
                transactions[tx].status = COMMITTED;
                assert(accounts[acc_id].balance >= 0 && atm_cash[atm_id] >= 0);
            }
            :: atomic{
                accounts[acc_id].reserved = accounts[acc_id].reserved - amount;
                reserved_cash[atm_id] = reserved_cash[atm_id] - amount;
                transactions[tx].status = CANCELLED;
            }
            fi
        }
    od
}

