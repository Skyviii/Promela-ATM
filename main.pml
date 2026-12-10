#include "pending_state.pml"
#include "commit_timeout.pml"
#include "reserve_request.pml"
#include "result.pml"
init {
    byte i;

    atomic {
        init_accounts();
        i = 0;
        do
        :: i < ACCOUNT_COUNT ->
            printf("[INIT] account=%d owner=%e balance=%d reserved=%d\n",
                   i, accounts[i].owner, accounts[i].balance, accounts[i].reserved);
            i++;
        :: else -> break;
        od;

        i = 0;
        do
        :: i < ATM_COUNT ->
            atm_cash[i] = INITIAL_ATM_CASH;
            printf("[INIT] ATM=%d cash=%d reserved=%d\n", i, atm_cash[i], reserved_cash[i]);
            i++;
        :: else -> break;
        od;

        run ATM(0);
        run ATM(1);
        run Account_validation();
        run reserve_account_funds();
        run reserve_ATM_cash();
        run Bank();
        run ATM_Dispensing();
        run Result_Confirmation();

        /* Seven concurrent customers. Hieu has insufficient funds.
         * Edit these amounts/IDs to simulate other validation cases.
         * Account IDs use 0..6 and ATM IDs use 0..1.
         */
        run Withdraw_request(0, BACH,   0, 700);
        run Withdraw_request(1, VU,  1, 400);
        run Withdraw_request(2, VU,   0, 400);
        run Withdraw_request(3, NGUYEN, 1, 1000);
        run Withdraw_request(4, HIEU,   0, 400);
        // run Withdraw_request(5, PHAT,   1, 300);
        // run Withdraw_request(6, KHOA,   0, 500);
        // run Withdraw_request(0, DUC,    0, 100);    /* INVALID_ACCOUNT*/
        // run Withdraw_request(1, BACH, 0, 0);      /* INVALID_AMOUNT */
        // run Withdraw_request(2, BACH, 0, 1500);   /* LIMIT_EXCEEDED: 1500 > 1000 */
    }
}