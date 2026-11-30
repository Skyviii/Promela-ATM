/* ATM Banking System with Concurrent Withdrawals
 * Part: TIMEOUT, ERROR HANDLING, DEADLOCK FREEDOM
 *
 * Run:  see run.sh   (BUG_* flags inject bugs to show SPIN finds them)
 */

#define N_ACC   2
#define N_ATM   2
#define N_TXN   5
#define MAX_WD  80
#ifdef SMALL
#define N_RUN 3      /* only t0,t1,t2 are started (fast, for LTL) */
#else
#define N_RUN 5      /* all txns incl. error cases */
#endif

mtype = {
  /* transaction states */
  FREE, PENDING, RESERVED, COMMITTED, COMPLETED,
  REJECTED, CANCELLED, REVERSED, RECOVERY_PENDING,
  /* messages */
  REQ, FUNDS_OK, DENIED, DUP, CASH_OK, CASH_FAIL,
  COMMIT_REQ, COMMIT_OK, COMMIT_DENIED,
  DONE_OK, DONE_FAIL, DONE_UNKNOWN, RECON_OK, RECON_FAIL
};

/* ---------- shared data ---------- */
int  acc_total[N_ACC];  int acc_res[N_ACC];
int  atm_total[N_ATM];  int atm_res[N_ATM];

mtype tstate[N_TXN];                 /* transaction state            */
int   t_acc[N_TXN];                  /* request: account id          */
byte  t_atm[N_TXN];                  /* request: ATM id              */
int   t_amt[N_TXN];                  /* request: amount              */
bool  t_facc[N_TXN];                 /* txn currently holds funds    */
bool  t_fatm[N_TXN];                 /* txn currently holds ATM cash */
byte  debit_cnt[N_TXN];              /* how often txn debited account*/

chan bank_in  = [20] of { mtype, byte };
chan atm_in[N_ATM]  = [10] of { byte };
chan atm_rsp[N_ATM] = [10] of { mtype, byte };

/* ---------- helpers ---------- */
#define is_final(t) (tstate[t]==COMPLETED || tstate[t]==REJECTED || \
                     tstate[t]==CANCELLED || tstate[t]==REVERSED)
/* txn has passed the RESERVED stage -> timeout can no longer fire */
#define past_reserved(t) (tstate[t]==COMMITTED || tstate[t]==COMPLETED || \
                          tstate[t]==REJECTED  || tstate[t]==REVERSED  || \
                          tstate[t]==RECOVERY_PENDING || tstate[t]==CANCELLED)

/* Release both reservations of txn t (used by timeout) */
inline release_both(t) {
  acc_res[t_acc[t]] = acc_res[t_acc[t]] - t_amt[t];  t_facc[t] = false;
  atm_res[t_atm[t]] = atm_res[t_atm[t]] - t_amt[t];  t_fatm[t] = false
}

/* Runtime invariant (assert) - called after every state change */
inline check_inv() {
  assert(acc_total[0] - acc_res[0] >= 0 && acc_total[1] - acc_res[1] >= 0);
  assert(atm_total[0] - atm_res[0] >= 0 && atm_total[1] - atm_res[1] >= 0);
  assert(acc_res[0] >= 0 && acc_res[1] >= 0 && atm_res[0] >= 0 && atm_res[1] >= 0)
}

/* ================= CUSTOMER =================
 * The customer is the init process: it drops a withdrawal request
 * (txn id) into the queue of the chosen ATM.  (Not a separate proctype,
 * so fewer live processes -> cheaper fairness checking.)               */

/* ================= TIMEOUT WATCHDOG =================
 * One per transaction. While the txn is RESERVED the timeout may fire
 * at ANY moment (time is abstracted as non-determinism). It races with
 * COMMIT_REQ in Bank: both test tstate==RESERVED inside an atomic block,
 * so exactly one of them wins.                                          */
proctype Watchdog(byte t) {
  do
  :: atomic { tstate[t] == RESERVED ->        /* TIMEOUT WINS */
       release_both(t);
       tstate[t] = CANCELLED;
       check_inv() };
     break
  :: past_reserved(t) -> break                /* commit/reject won: exit */
  od
}

/* ================= CENTRAL BANKING SERVICE ================= */
proctype Bank() {
  byte t;
  end_bank:
  do
  /* ---- validate + reserve funds, ERROR PATHS -> REJECTED ---- */
  :: bank_in ? REQ, t ->
     atomic {
       if
       :: tstate[t] != FREE ->                       /* duplicate txn id */
#ifdef BUG_DUP
            skip                                     /* BUG: no reply -> ATM blocks */
#else
            atm_rsp[t_atm[t]] ! DUP, t
#endif
       :: tstate[t] == FREE ->
            if
            :: t_acc[t] < 0 || t_acc[t] >= N_ACC ->  /* invalid account */
                 tstate[t] = REJECTED; atm_rsp[t_atm[t]] ! DENIED, t
            :: t_acc[t] >= 0 && t_acc[t] < N_ACC && t_amt[t] <= 0 ->   /* zero/negative */
                 tstate[t] = REJECTED; atm_rsp[t_atm[t]] ! DENIED, t
            :: t_acc[t] >= 0 && t_acc[t] < N_ACC && t_amt[t] > MAX_WD ->/* over limit */
                 tstate[t] = REJECTED; atm_rsp[t_atm[t]] ! DENIED, t
            :: t_acc[t] >= 0 && t_acc[t] < N_ACC && t_amt[t] > 0 && t_amt[t] <= MAX_WD ->
                 if
                 :: acc_total[t_acc[t]] - acc_res[t_acc[t]] >= t_amt[t] ->
                      acc_res[t_acc[t]] = acc_res[t_acc[t]] + t_amt[t];
                      t_facc[t] = true; tstate[t] = PENDING;
                      atm_rsp[t_atm[t]] ! FUNDS_OK, t
                 :: else ->                          /* insufficient funds */
                      tstate[t] = REJECTED; atm_rsp[t_atm[t]] ! DENIED, t
                 fi
            fi
       fi;
       check_inv()
     }

  /* ---- ATM cash reserved -> RESERVED ---- */
  :: bank_in ? CASH_OK, t ->
     atomic { tstate[t] = RESERVED; check_inv() }

  /* ---- ATM could not reserve cash: release funds -> REJECTED ---- */
  :: bank_in ? CASH_FAIL, t ->
     atomic {
       acc_res[t_acc[t]] = acc_res[t_acc[t]] - t_amt[t]; t_facc[t] = false;
       tstate[t] = REJECTED; check_inv()
     }

  /* ---- COMMIT (races with Watchdog) ---- */
  :: bank_in ? COMMIT_REQ, t ->
     atomic {
#ifdef BUG_NO_STATE_CHECK
       if :: true ->                                  /* BUG: commits even after timeout */
#else
       if :: tstate[t] == RESERVED ->                 /* COMMIT WINS */
#endif
            acc_total[t_acc[t]] = acc_total[t_acc[t]] - t_amt[t];   /* debit ONCE */
            acc_res[t_acc[t]]   = acc_res[t_acc[t]]   - t_amt[t];
            t_facc[t] = false; debit_cnt[t] = debit_cnt[t] + 1;
            tstate[t] = COMMITTED;
            atm_rsp[t_atm[t]] ! COMMIT_OK, t
       :: else ->                                     /* timeout already won */
#ifdef BUG_TIMEOUT_NO_REPLY
            skip                                      /* BUG: ATM waits forever */
#else
            atm_rsp[t_atm[t]] ! COMMIT_DENIED, t
#endif
       fi;
       check_inv()
     }

  /* ---- dispense results ---- */
  :: bank_in ? DONE_OK, t ->   atomic { tstate[t] = COMPLETED; check_inv() }
  :: bank_in ? DONE_FAIL, t -> atomic {                    /* confirmed failure */
       acc_total[t_acc[t]] = acc_total[t_acc[t]] + t_amt[t];       /* compensating credit */
       tstate[t] = REVERSED; check_inv() }
  :: bank_in ? DONE_UNKNOWN, t -> atomic { tstate[t] = RECOVERY_PENDING }
  :: bank_in ? RECON_OK, t ->  atomic { tstate[t] = COMPLETED; check_inv() }
  :: bank_in ? RECON_FAIL, t -> atomic {
       acc_total[t_acc[t]] = acc_total[t_acc[t]] + t_amt[t];
       tstate[t] = REVERSED; check_inv() }
  od
}

/* ================= ATM ================= */
proctype ATM(byte a) {
  byte t, r; mtype m; bool ok;
  end_atm:
  do
  :: atm_in[a] ? t ->
     bank_in ! REQ, t;
     atm_rsp[a] ? m, r;
     if
     :: m == DENIED || m == DUP -> skip              /* error: final answer to customer */
     :: m == FUNDS_OK ->
          /* authoritative cash check + reservation in ONE atomic step */
          atomic {
            if
            :: atm_total[a] - atm_res[a] >= t_amt[t] ->
                 atm_res[a] = atm_res[a] + t_amt[t]; t_fatm[t] = true; ok = true
            :: else -> ok = false
            fi;
            check_inv()
          };
          if
          :: !ok -> bank_in ! CASH_FAIL, t           /* error: not enough cash */
          :: ok  ->
               bank_in ! CASH_OK, t;
               bank_in ! COMMIT_REQ, t;
               atm_rsp[a] ? m, r;
               if
               :: m == COMMIT_DENIED -> skip         /* timeout won: Watchdog already released both */
               :: m == COMMIT_OK ->
                    if
                    :: true ->                       /* dispensed OK */
                         atomic { atm_total[a] = atm_total[a] - t_amt[t];
                                  atm_res[a]   = atm_res[a]   - t_amt[t];
                                  t_fatm[t] = false; check_inv() };
                         bank_in ! DONE_OK, t
                    :: true ->                       /* confirmed failure */
                         atomic { atm_res[a] = atm_res[a] - t_amt[t];
                                  t_fatm[t] = false; check_inv() };
                         bank_in ! DONE_FAIL, t
                    :: true ->                       /* unknown result -> recovery */
                         bank_in ! DONE_UNKNOWN, t;
                         if                          /* reconcile with ATM log */
                         :: true ->
                              atomic { atm_total[a] = atm_total[a] - t_amt[t];
                                       atm_res[a]   = atm_res[a]   - t_amt[t];
                                       t_fatm[t] = false; check_inv() };
                              bank_in ! RECON_OK, t
                         :: true ->
                              atomic { atm_res[a] = atm_res[a] - t_amt[t];
                                       t_fatm[t] = false; check_inv() };
                              bank_in ! RECON_FAIL, t
                         fi
                    fi
               fi
          fi
     fi
  od
}

/* ================= SYSTEM ================= */
init {
  byte i;
  acc_total[0] = 100; acc_total[1] = 100;
  atm_total[0] = 100; atm_total[1] = 100;
  i = 0;                                  /* mtype values start at 1, so 0 != FREE */
  do :: i < N_TXN -> tstate[i] = FREE; i++
     :: else -> break
  od;

  /* t0 and t1: same account, 60+60 > 100        -> only one may succeed */
  t_acc[0] = 0; t_atm[0] = 0; t_amt[0] = 60;
  t_acc[1] = 0; t_atm[1] = 1; t_amt[1] = 60;
  /* t2 competes with t0 for cash of ATM 0 (60+50 > 100) */
  t_acc[2] = 1; t_atm[2] = 0; t_amt[2] = 50;
  /* t3: zero amount, t4: invalid account         -> REJECTED */
  t_acc[3] = 1; t_atm[3] = 1; t_amt[3] = 0;
  t_acc[4] = 9; t_atm[4] = 1; t_amt[4] = 20;

  atomic {
    run Bank();
    run ATM(0); run ATM(1);
    i = 0;
    do :: i < N_RUN -> run Watchdog(i); atm_in[t_atm[i]] ! i; i++
       :: else -> break
    od;
    atm_in[t_atm[0]] ! 0       /* DUPLICATE request with same txn id */
  }
}

/* ================= PROPERTIES ================= */
#define bal_ok  (acc_total[0]-acc_res[0] >= 0 && acc_total[1]-acc_res[1] >= 0)
#define cash_ok (atm_total[0]-atm_res[0] >= 0 && atm_total[1]-atm_res[1] >= 0)
#define nodup   (debit_cnt[0]<=1 && debit_cnt[1]<=1 && debit_cnt[2]<=1 && \
                 debit_cnt[3]<=1 && debit_cnt[4]<=1)
#define consist(t) ((tstate[t]==REJECTED || tstate[t]==CANCELLED) -> debit_cnt[t]==0)
#define cons_ok (consist(0) && consist(1) && consist(2) && consist(3) && consist(4))
#define fin(t)  (tstate[t]==COMPLETED || tstate[t]==REJECTED || \
                 tstate[t]==CANCELLED || tstate[t]==REVERSED)
#define held(t) (t_facc[t] || t_fatm[t])

/* safety */
ltl s_balance { [] bal_ok }
ltl s_cash    { [] cash_ok }
ltl s_nodup   { [] nodup }
ltl s_consist { [] cons_ok }
/* liveness (check with weak fairness: pan -a -f) */
ltl l_result  { [] ((tstate[0]==PENDING -> <> fin(0)) && (tstate[1]==PENDING -> <> fin(1)) &&
                    (tstate[2]==PENDING -> <> fin(2))) }
ltl l_release { [] ((held(0) -> <> !held(0)) && (held(1) -> <> !held(1)) &&
                    (held(2) -> <> !held(2))) }
