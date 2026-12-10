/* PART 4 (Khai): TIMEOUT WITH ERROR AND DEADLOCK PROCESS   -- lecture style
 *
 *

#define N_TXN 3
#define AMT   30
*/
mtype = { RESERVED, COMMITTED, CANCELLED, COMMIT_REQ, COMMIT_OK, COMMIT_DENIED };

int   acc_total = 100, acc_res = 0;      /* one account (stub) */
int   atm_total = 100, atm_res = 0;      /* one ATM     (stub) */
mtype tstate[N_TXN];
byte  debit_cnt[N_TXN];

chan bank_in    = [N_TXN] of { mtype, byte };
chan rsp[N_TXN] = [1]     of { mtype };

inline check() {
  assert(acc_total - acc_res >= 0 && atm_total - atm_res >= 0 &&
         acc_res >= 0 && atm_res >= 0)
}

/* ===== 1. TIMEOUT =====
 * Promela's global "timeout" is true only when NO other statement in the
 * whole system can execute (the system hangs). So: a txn that is still
 * RESERVED while the system hangs "timed out" -> ERROR PATH: release both
 * reservations and cancel. The end label makes "waiting here" a valid end
 * state (the txn was committed, nothing left to watch).                      */
proctype Watchdog(byte t) {
  end_watchdog:
  atomic { (timeout && tstate[t] == RESERVED) ->
    acc_res = acc_res - AMT;
    atm_res = atm_res - AMT;
    tstate[t] = CANCELLED;
    check()
  }
}

/* ===== 2. COMMIT RULE (what part 2 must contain: one guard) ===== */
proctype Bank() {
  byte t;
  end_bank:
  do
  :: bank_in ? COMMIT_REQ, t ->
     atomic {
       if :: tstate[t] == RESERVED ->                 /* commit wins                  */
            acc_total = acc_total - AMT; acc_res = acc_res - AMT;   /* debit once      */
            atm_total = atm_total - AMT; atm_res = atm_res - AMT;   /* (stub: dispense)*/
            debit_cnt[t] = debit_cnt[t] + 1;
            tstate[t] = COMMITTED; rsp[t] ! COMMIT_OK
       :: else ->                                     /* timeout already won          */
            rsp[t] ! COMMIT_DENIED                    /* DEADLOCK RULE: always answer */
       fi;
       check()
     }
  od
}

/* ===== stub of the ATM side: three possible behaviours ===== */
proctype Client(byte t) {
  if
  :: bank_in ! COMMIT_REQ, t; rsp[t] ? _              /* confirms in time            */
  :: skip                                             /* never confirms -> timeout   */
  :: true ->                                          /* confirms too late:          */
       tstate[t] == CANCELLED;                        /*   waits until the timeout won */
       bank_in ! COMMIT_REQ, t; rsp[t] ? _
  fi
}

init {
  byte i;
  atomic {
    for (i : 0 .. N_TXN - 1) {
      tstate[i] = RESERVED; acc_res = acc_res + AMT; atm_res = atm_res + AMT;
      run Watchdog(i); run Client(i)
    }
    run Bank()
  }
}

/* ===== PROPERTIES ===== */
/* safety: never debited twice; a CANCELLED txn is never debited */
ltl exclusive { [] ( debit_cnt[0]<=1 && debit_cnt[1]<=1 && debit_cnt[2]<=1 &&
                     !(tstate[0]==CANCELLED && debit_cnt[0]>0) &&
                     !(tstate[1]==CANCELLED && debit_cnt[1]>0) &&
                     !(tstate[2]==CANCELLED && debit_cnt[2]>0) ) }
/* liveness: every RESERVED txn is eventually committed or cancelled */
ltl decided { [] ( (tstate[0]==RESERVED -> <> (tstate[0]==COMMITTED || tstate[0]==CANCELLED)) &&
                   (tstate[1]==RESERVED -> <> (tstate[1]==COMMITTED || tstate[1]==CANCELLED)) &&
                   (tstate[2]==RESERVED -> <> (tstate[2]==COMMITTED || tstate[2]==CANCELLED)) ) }
/* liveness: in the end no reservation is left behind */
ltl released { <> [] (acc_res == 0 && atm_res == 0) }
