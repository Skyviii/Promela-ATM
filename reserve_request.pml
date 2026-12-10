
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
chan dispense_request    = [0] of { byte, byte, byte, int };
/* VALID yes: reserve acc funds -> reserve atm cash yes: transaction reserve yes: committed, atm dispenses 
                                                                             no: release both reservations 
                                                    no: release acc funds
         no: REJECTED*/

proctype reserve_account_funds() {
    byte tx, account_id, atm_id;
    int amount;
    bool success;
    
    do
    :: pending_request ? tx, account_id, atm_id, amount ->
        atomic {
            if
            :: amount <= accounts[account_id].balance - accounts[account_id].reserved ->
                accounts[account_id].reserved = accounts[account_id].reserved + amount;
                success = true;
            :: else ->
                success = false;
            fi
        };

        if
        :: success -> 
            printf("[TX %d] Account funds reserved\n", tx);
            reserve_cash ! tx , account_id, atm_id, amount;
        :: else -> 
            transactions[tx].status = REJECTED;
            transactions[tx].reason = INSUFFICIENT_FUNDS;
            log_transaction(tx);
        fi
    od
}


proctype reserve_ATM_cash() {
    byte tx, account_id, atm_id;
    int amount;
    bool success;
    do
    :: reserve_cash ? tx, account_id, atm_id, amount ->
        atomic {
            if
            :: amount <= atm_cash[atm_id] - reserved_cash[atm_id] ->
                reserved_cash[atm_id] = reserved_cash[atm_id] + amount;
                success = true;
            :: else -> 
                success = false;
            fi
        };

        if
        :: success ->
            transactions[tx].status = RESERVED;
            log_transaction(tx);
            transaction_reserve ! tx , account_id, atm_id, amount;
        :: else -> 
            accounts[account_id].reserved = accounts[account_id].reserved - amount;
            transactions[tx].status = REJECTED;
            transactions[tx].reason = INSUFFICIENT_CASH;
            log_transaction(tx);
            printf("[TX %d] Released account funds\n", tx)
        fi
    od
}

proctype commit_transaction() {
    byte tx, account_id, atm_id;
    int amount;
    do
    :: transaction_reserve ? tx, account_id, atm_id, amount ->
        if  
        ::  //COMMIT WIN
        atomic {
            accounts[account_id].reserved = accounts[account_id].reserved - amount; //(1)
            accounts[account_id].balance  = accounts[account_id].balance  - amount; //(2)
            reserved_cash[atm_id] = reserved_cash[atm_id] - amount;
            atm_cash[atm_id]      = atm_cash[atm_id]      - amount;
            transactions[tx].status = COMMITTED;
        }; /*NEED ATOMIC, ELSE VIOLATE FUNDS_OK IF 1 ACCOUNT DO 2 TRANSACTION AT SAME TIME
        LIKE VU DOES 2 400 REQ, TRANSACTION 1 COMMITTING -> RESERVE BACK TO 0 (1), BALANCE STILL 500 (not done 2 yet)
                    THEN  TRANSACTION 2 CHECK 400 < 500 SO RESERVE = 400 BUT BALANCE IS 100 (from step 2 of trans1)
                    THEN RESERVE > BALANCE*/
            log_transaction(tx);
            dispense_request ! tx, account_id, atm_id, amount;
        
        ::  //TIMEOUT WIN
            accounts[account_id].reserved = accounts[account_id].reserved - amount;
            reserved_cash[atm_id] = reserved_cash[atm_id] - amount;
            transactions[tx].status = CANCELLED;      
            log_transaction(tx);  
        fi
    od
}

