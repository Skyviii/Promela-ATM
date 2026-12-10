/* PART 4 (Khai): TIMEOUT WITH ERROR AND DEADLOCK PROCESS   -- lecture style
 */
chan dispense_request    = [0] of { byte, byte, byte, int };   
chan commit_request      = [REQUEST_COUNT] of { byte };
chan commit_reply[REQUEST_COUNT] = [1] of { mtype };           /* COMMIT_OK / COMMIT_DENIED */

proctype Confirm_client(byte tx) {
    if
    :: commit_request ! tx; commit_reply[tx] ? _          /* commit wins */
    :: skip                                               /* never confirms -> timeout */
    :: true ->                                            /* confirms too late: waits until the timeout won */
        transactions[tx].status == CANCELLED;
        commit_request ! tx; commit_reply[tx] ? _
    fi
}

proctype Watchdog(byte tx) {
    byte account_id, atm_id;
    int amount;
end_watchdog:
    atomic {
        (timeout && transactions[tx].status == RESERVED) ->
            account_id = transactions[tx].account_id;
            atm_id     = transactions[tx].atm_id;
            amount     = transactions[tx].amount;
            accounts[account_id].reserved = accounts[account_id].reserved - amount;
            reserved_cash[atm_id]         = reserved_cash[atm_id]         - amount;
            transactions[tx].status = CANCELLED          /* Release Both */
    };
    log_transaction(tx)
}


proctype Bank() {
    byte tx, account_id, atm_id;
    int amount;
    bool granted;
end_bank:
    do
    :: commit_request ? tx ->
        atomic {
            if
            :: transactions[tx].status == RESERVED ->        /* commit wins: Debit Once */
                account_id = transactions[tx].account_id;
                atm_id     = transactions[tx].atm_id;
                amount     = transactions[tx].amount;
                accounts[account_id].reserved = accounts[account_id].reserved - amount;
                accounts[account_id].balance  = accounts[account_id].balance  - amount;
                reserved_cash[atm_id] = reserved_cash[atm_id] - amount;
                atm_cash[atm_id]      = atm_cash[atm_id]      - amount;
                transactions[tx].status = COMMITTED;
                assert(accounts[account_id].balance >= 0 && atm_cash[atm_id] >= 0);
                granted = true
            :: else -> granted = false                       /* timeout already won */
            fi
        };
        if
        :: granted ->
            log_transaction(tx);
            commit_reply[tx] ! COMMIT_OK;
            dispense_request ! tx, account_id, atm_id, amount
        :: else ->
            printf("[TX %d] Commit denied: transaction already cancelled\n", tx);
            commit_reply[tx] ! COMMIT_DENIED                 /* DEADLOCK RULE: always answer */
        fi
    od
}