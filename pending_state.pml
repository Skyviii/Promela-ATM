/* Part 1: withdrawal request -> validation -> PENDING or REJECTED.
 * No reservation, debit, dispensing or timeout is performed here.
 *
 * Simulate and save the log (PowerShell):
 *   spin pending_state.pml > pending_state.log
 * A new simulation resets accounts and both ATM inventories.
 */
#include "accounts.pml"

#define ATM_COUNT 2
#define REQUEST_COUNT 7
#define INITIAL_ATM_CASH 1000
#define MAX_WITHDRAWAL 1000

mtype = { NEWREQ, PENDING, REJECTED };
mtype = { NONE, VALIDATED, INVALID_ACCOUNT, INVALID_AMOUNT,
          LIMIT_EXCEEDED, INSUFFICIENT_FUNDS, INSUFFICIENT_CASH };

typedef Transaction {
    byte account_id;
    byte atm_id;
    int amount;
    mtype status;
    mtype reason;
}

Transaction transactions[REQUEST_COUNT];
int atm_cash[ATM_COUNT];
int reserved_cash[ATM_COUNT];
byte checked_count = 0;

/* Messages contain: transaction ID, account ID, ATM ID, amount.
 * Each ATM has its own request channel. Both use the same bank.
 */
chan atm_request[ATM_COUNT] = [0] of { byte, byte, byte, int };
chan bank_request = [0] of { byte, byte, byte, int };

/* Handoff to the reserve/commit part. Only validated requests enter.
 * The buffer fits every request, so this part runs without a consumer.
 * A later process can receive: pending_request ? tx, account, atm, amount.
 */
chan pending_request = [REQUEST_COUNT] of { byte, byte, byte, int };

/* Can also be called after state changes in later project parts.
 * printf produces the audit log during simulation, not during pan runs.
 */
inline log_transaction(tx) {
    printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n",
           tx, transactions[tx].account_id, transactions[tx].atm_id,
           transactions[tx].amount, transactions[tx].status,
           transactions[tx].reason);
}

/* The example assigns each customer one unique transaction ID, 0..6. */
proctype Withdraw_request(byte tx, account_id, atm_id; int amount) {
    atomic {
        assert(tx < REQUEST_COUNT);
        assert(atm_id < ATM_COUNT);
        transactions[tx].account_id = account_id;
        transactions[tx].atm_id = atm_id;
        transactions[tx].amount = amount;
        transactions[tx].status = NEWREQ;
        transactions[tx].reason = NONE;
        log_transaction(tx);
    }
    atm_request[atm_id] ! tx, account_id, atm_id, amount;
}

proctype ATM(byte id) {
    byte tx, account_id, atm_id;
    int amount;

end_atm:
    do
    :: atm_request[id] ? tx, account_id, atm_id, amount ->
        printf("[TX %d] ATM %d received request; forwarding to bank\n", tx, id);
        bank_request ! tx, account_id, atm_id, amount;
    od;
}

proctype Account_validation() {
    byte tx, account_id, atm_id;
    int amount;

end_bank:
    do
    :: bank_request ? tx, account_id, atm_id, amount ->
        atomic {
            transactions[tx].status = PENDING;
            printf("[TX %d] Bank received request; validation started\n", tx);
            log_transaction(tx);

            /* Check the ID before accessing the accounts array. */
            if
            :: account_id >= ACCOUNT_COUNT ->
                transactions[tx].reason = INVALID_ACCOUNT;
            :: else ->
                printf("[TX %d] owner=%e balance=%d reserved=%d ATM_cash=%d ATM_reserved=%d\n",
                       tx, accounts[account_id].owner,
                       accounts[account_id].balance,
                       accounts[account_id].reserved,
                       atm_cash[atm_id], reserved_cash[atm_id]);
                if
                :: amount <= 0 ->
                    transactions[tx].reason = INVALID_AMOUNT;
                :: amount > MAX_WITHDRAWAL ->
                    transactions[tx].reason = LIMIT_EXCEEDED;
                :: else ->
                    if
                    :: amount > accounts[account_id].balance - accounts[account_id].reserved ->
                        transactions[tx].reason = INSUFFICIENT_FUNDS;
                    :: else ->
                        if
                        :: amount > atm_cash[atm_id] - reserved_cash[atm_id] ->
                            transactions[tx].reason = INSUFFICIENT_CASH;
                        :: else ->
                            transactions[tx].reason = VALIDATED;
                        fi;
                    fi;
                fi;
            fi;

            if
            :: transactions[tx].reason == VALIDATED ->
                assert(amount > 0 && amount <= MAX_WITHDRAWAL);
                assert(amount <= accounts[account_id].balance - accounts[account_id].reserved);
                assert(amount <= atm_cash[atm_id] - reserved_cash[atm_id]);
                pending_request ! tx, account_id, atm_id, amount;
                log_transaction(tx);
                printf("[TX %d] Queued for reservation; balance and cash unchanged\n", tx);
            :: else ->
                transactions[tx].status = REJECTED;
                log_transaction(tx);
            fi;
            checked_count++;
        }
    od;
}

/* This stage promises validation, not a final withdrawal result. */
ltl requests_checked { <> (checked_count == REQUEST_COUNT) }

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

        /* Seven concurrent customers. Hieu has insufficient funds.
         * Edit these amounts/IDs to simulate other validation cases.
         * Account IDs use 0..6 and ATM IDs use 0..1.
         */
        run Withdraw_request(0, BACH,   0, 500);
        run Withdraw_request(1, KHANH,  1, 200);
        run Withdraw_request(2, VU,     0, 100);
        run Withdraw_request(3, NGUYEN, 1, 1000);
        run Withdraw_request(4, HIEU,   0, 400);
        run Withdraw_request(5, PHAT,   1, 300);
        run Withdraw_request(6, KHOA,   0, 500);
    }
}
