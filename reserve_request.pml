int balance = 1000;
int cash_available = 500;
mtype = { NEWREQ, REJECTED, CANCELLED, COMMITTED };
mtype status = NEWREQ;

ltl non_negative_balance { [] (balance >= 0) }
ltl non_negative_cash { [] (cash_available >= 0) }
ltl refund { [] ((status == CANCELLED || status == REJECTED) -> (balance == 1000 && cash_available == 500)) }

chan req            = [0] of {int};
chan reserve_funds = [0] of {int};
chan reserve_cash = [0] of {int};
chan transaction_reserve = [0] of {int};

active proctype Withdraw_request() {
    if
    :: req ! 500;   // valid request
    :: req ! 700;   // <balance, >cash_available
    :: req ! 1001; // >balance
    :: req ! 0;     // invalid request
    fi;
}


/* VALID yes: reserve acc funds -> reserve atm cash yes: transaction reserve yes: committed, atm dispenses 
                                                                             no: release both reservations 
                                                    no: release acc funds
         no: REJECTED*/

active proctype valid() {
    int amount;
    req ? amount;
    if
    :: amount > 0 -> reserve_funds ! amount;
    :: else -> status = REJECTED;
    fi;
}


active proctype reserve_account_funds() {
    int amount;
    bool success;
    reserve_funds ? amount;
    atomic {
        if
        :: amount <= balance -> balance = balance - amount;
            success = true;
        :: else -> success = false;
        fi
    };

    if
    :: success -> reserve_cash ! amount;
    :: else -> status = REJECTED;
    fi;
}


active proctype reserve_ATM_cash() {
    int amount;
    reserve_cash ? amount;
    if
    :: amount <= cash_available -> cash_available = cash_available - amount;
        transaction_reserve ! amount;
    :: else ->atomic { status = REJECTED;  balance = balance + amount; }
    fi;
}

active proctype commit_transaction() {
    int dispense_amount;
    transaction_reserve ? dispense_amount;
    if
    :: status = COMMITTED;
        //COMMITED, ATM DISPENSES CASH
    :: atomic { status = CANCELLED; 
        balance = balance + dispense_amount; 
        cash_available = cash_available + dispense_amount; }//timeout wins
    fi;
}

