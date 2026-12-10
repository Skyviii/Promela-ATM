chan dispense_result     = [0] of { byte, bool };
proctype ATM_Dispensing()
{
    byte tx, account_id, atm_id;
    int amount;
    bool dispensed;

    do
    :: dispense_request ? tx, account_id, atm_id, amount ->

        printf("[TX %d] ATM %d: Checking dispensing result...\n", tx, atm_id);

        if
        :: dispensed = true;
        :: dispensed = false;
        fi;

        dispense_result ! tx, dispensed;
    od
}

proctype Result_Confirmation()
{
    byte tx, account_id;
    bool dispensed;

    do
    :: dispense_result ? tx, dispensed ->

        account_id = transactions[tx].account_id;

        if
        :: dispensed == true ->
            atomic {
                transactions[tx].status = COMPLETED;
            }
            printf("[TX %d] COMPLETED - Cash dispensed successfully\n", tx);

        :: dispensed == false ->
            atomic {
                accounts[account_id].balance =
                    accounts[account_id].balance + transactions[tx].amount;

                atm_cash[transactions[tx].atm_id] =
                    atm_cash[transactions[tx].atm_id] +
                    transactions[tx].amount;

                transactions[tx].status = REFUNDED;
            }
            printf("[TX %d] REFUNDED - Cash not dispensed, balance restored\n", tx);
        fi
    od
}
