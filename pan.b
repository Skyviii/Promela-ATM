	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* CLAIM cash_ok */
;
		
	case 3: // STATE 1
		goto R999;

	case 4: // STATE 10
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* CLAIM funds_ok */
;
		
	case 5: // STATE 1
		goto R999;

	case 6: // STATE 10
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* CLAIM requests_checked */
;
		;
		
	case 8: // STATE 6
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC :init: */

	case 9: // STATE 16
		;
		((P10 *)_this)->i = trpt->bup.ovals[14];
		now.accounts[6].balance = trpt->bup.ovals[13];
		now.accounts[6].owner = trpt->bup.ovals[12];
		now.accounts[5].balance = trpt->bup.ovals[11];
		now.accounts[5].owner = trpt->bup.ovals[10];
		now.accounts[4].balance = trpt->bup.ovals[9];
		now.accounts[4].owner = trpt->bup.ovals[8];
		now.accounts[3].balance = trpt->bup.ovals[7];
		now.accounts[3].owner = trpt->bup.ovals[6];
		now.accounts[2].balance = trpt->bup.ovals[5];
		now.accounts[2].owner = trpt->bup.ovals[4];
		now.accounts[1].balance = trpt->bup.ovals[3];
		now.accounts[1].owner = trpt->bup.ovals[2];
		now.accounts[0].balance = trpt->bup.ovals[1];
		now.accounts[0].owner = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 15);
		goto R999;

	case 10: // STATE 19
		;
		((P10 *)_this)->i = trpt->bup.oval;
		;
		goto R999;

	case 11: // STATE 25
		;
		((P10 *)_this)->i = trpt->bup.oval;
		;
		goto R999;

	case 12: // STATE 29
		;
		((P10 *)_this)->i = trpt->bup.ovals[1];
		now.atm_cash[ Index(((P10 *)_this)->i, 2) ] = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;

	case 13: // STATE 35
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 14: // STATE 36
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 15: // STATE 37
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 16: // STATE 38
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 17: // STATE 39
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 18: // STATE 40
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 19: // STATE 41
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 20: // STATE 42
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 21: // STATE 43
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 22: // STATE 44
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 23: // STATE 45
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 24: // STATE 46
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 25: // STATE 47
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 26: // STATE 49
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Result_Confirmation */

	case 27: // STATE 1
		;
		XX = 1;
		unrecv(now.dispense_result, XX-1, 0, ((int)((P9 *)_this)->tx), 1);
		unrecv(now.dispense_result, XX-1, 1, ((int)((P9 *)_this)->dispensed), 0);
		((P9 *)_this)->tx = trpt->bup.ovals[0];
		((P9 *)_this)->dispensed = trpt->bup.ovals[1];
		;
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;

	case 28: // STATE 2
		;
		((P9 *)_this)->account_id = trpt->bup.oval;
		;
		goto R999;

	case 29: // STATE 3
		;
	/* 0 */	((P9 *)_this)->dispensed = trpt->bup.oval;
		;
		;
		goto R999;

	case 30: // STATE 4
		;
		now.transactions[ Index(((P9 *)_this)->tx, 5) ].status = trpt->bup.oval;
		;
		goto R999;

	case 31: // STATE 7
		;
	/* 0 */	((P9 *)_this)->dispensed = trpt->bup.oval;
		;
		;
		goto R999;

	case 32: // STATE 10
		;
		now.transactions[ Index(((P9 *)_this)->tx, 5) ].status = trpt->bup.ovals[2];
		now.atm_cash[ Index(now.transactions[ Index(((P9 *)_this)->tx, 5) ].atm_id, 2) ] = trpt->bup.ovals[1];
		now.accounts[ Index(((P9 *)_this)->account_id, 7) ].balance = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 3);
		goto R999;

	case 33: // STATE 18
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC ATM_Dispensing */

	case 34: // STATE 1
		;
	/* 1 */	((P8 *)_this)->amount = trpt->bup.ovals[5];
	/* 0 */	((P8 *)_this)->account_id = trpt->bup.ovals[4];
		XX = 1;
		unrecv(now.dispense_request, XX-1, 0, ((int)((P8 *)_this)->tx), 1);
		unrecv(now.dispense_request, XX-1, 1, ((int)((P8 *)_this)->account_id), 0);
		unrecv(now.dispense_request, XX-1, 2, ((int)((P8 *)_this)->atm_id), 0);
		unrecv(now.dispense_request, XX-1, 3, ((P8 *)_this)->amount, 0);
		((P8 *)_this)->tx = trpt->bup.ovals[0];
		((P8 *)_this)->account_id = trpt->bup.ovals[1];
		((P8 *)_this)->atm_id = trpt->bup.ovals[2];
		((P8 *)_this)->amount = trpt->bup.ovals[3];
		;
		;
		ungrab_ints(trpt->bup.ovals, 6);
		goto R999;
;
		;
		
	case 36: // STATE 3
		;
		((P8 *)_this)->dispensed = trpt->bup.oval;
		;
		goto R999;

	case 37: // STATE 4
		;
		((P8 *)_this)->dispensed = trpt->bup.oval;
		;
		goto R999;

	case 38: // STATE 7
		;
		_m = unsend(now.dispense_result);
		;
		goto R999;

	case 39: // STATE 11
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC reserve_ATM_cash */

	case 40: // STATE 1
		;
		XX = 1;
		unrecv(now.reserve_cash, XX-1, 0, ((int)((P7 *)_this)->tx), 1);
		unrecv(now.reserve_cash, XX-1, 1, ((int)((P7 *)_this)->account_id), 0);
		unrecv(now.reserve_cash, XX-1, 2, ((int)((P7 *)_this)->atm_id), 0);
		unrecv(now.reserve_cash, XX-1, 3, ((P7 *)_this)->amount, 0);
		((P7 *)_this)->tx = trpt->bup.ovals[0];
		((P7 *)_this)->account_id = trpt->bup.ovals[1];
		((P7 *)_this)->atm_id = trpt->bup.ovals[2];
		((P7 *)_this)->amount = trpt->bup.ovals[3];
		;
		;
		ungrab_ints(trpt->bup.ovals, 4);
		goto R999;

	case 41: // STATE 4
		;
		((P7 *)_this)->success = trpt->bup.ovals[1];
		now.reserved_cash[ Index(((P7 *)_this)->atm_id, 2) ] = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;
;
		
	case 42: // STATE 8
		goto R999;

	case 43: // STATE 6
		;
		((P7 *)_this)->success = trpt->bup.oval;
		;
		goto R999;

	case 44: // STATE 10
		;
	/* 0 */	((P7 *)_this)->success = trpt->bup.oval;
		;
		;
		goto R999;

	case 45: // STATE 11
		;
		now.transactions[ Index(((P7 *)_this)->tx, 5) ].status = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 47: // STATE 14
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 48: // STATE 15
		;
	/* 0 */	((P7 *)_this)->tx = trpt->bup.oval;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 49: // STATE 17
		;
		now.accounts[ Index(((P7 *)_this)->account_id, 7) ].reserved = trpt->bup.oval;
		;
		goto R999;

	case 50: // STATE 18
		;
		now.transactions[ Index(((P7 *)_this)->tx, 5) ].status = trpt->bup.oval;
		;
		goto R999;

	case 51: // STATE 19
		;
		now.transactions[ Index(((P7 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;
;
		;
		;
		;
		
	case 54: // STATE 28
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC reserve_account_funds */

	case 55: // STATE 1
		;
		XX = 1;
		unrecv(now.pending_request, XX-1, 0, ((int)((P6 *)_this)->tx), 1);
		unrecv(now.pending_request, XX-1, 1, ((int)((P6 *)_this)->account_id), 0);
		unrecv(now.pending_request, XX-1, 2, ((int)((P6 *)_this)->atm_id), 0);
		unrecv(now.pending_request, XX-1, 3, ((P6 *)_this)->amount, 0);
		((P6 *)_this)->tx = trpt->bup.ovals[0];
		((P6 *)_this)->account_id = trpt->bup.ovals[1];
		((P6 *)_this)->atm_id = trpt->bup.ovals[2];
		((P6 *)_this)->amount = trpt->bup.ovals[3];
		;
		;
		ungrab_ints(trpt->bup.ovals, 4);
		goto R999;

	case 56: // STATE 4
		;
		((P6 *)_this)->success = trpt->bup.ovals[1];
		now.accounts[ Index(((P6 *)_this)->account_id, 7) ].reserved = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;
;
		
	case 57: // STATE 8
		goto R999;

	case 58: // STATE 6
		;
		((P6 *)_this)->success = trpt->bup.oval;
		;
		goto R999;

	case 59: // STATE 10
		;
	/* 0 */	((P6 *)_this)->success = trpt->bup.oval;
		;
		;
		goto R999;

	case 60: // STATE 12
		;
		_m = unsend(now.reserve_cash);
		;
		goto R999;

	case 61: // STATE 14
		;
		now.transactions[ Index(((P6 *)_this)->tx, 5) ].status = trpt->bup.oval;
		;
		goto R999;

	case 62: // STATE 15
		;
		now.transactions[ Index(((P6 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 64: // STATE 23
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Bank */

	case 65: // STATE 1
		;
		XX = 1;
		unrecv(now.commit_request, XX-1, 0, ((int)((P5 *)_this)->tx), 1);
		((P5 *)_this)->tx = trpt->bup.oval;
		;
		;
		goto R999;

	case 66: // STATE 12
		;
		((P5 *)_this)->granted = trpt->bup.ovals[8];
		now.transactions[ Index(((P5 *)_this)->tx, 5) ].status = trpt->bup.ovals[7];
		now.atm_cash[ Index(((P5 *)_this)->atm_id, 2) ] = trpt->bup.ovals[6];
		now.reserved_cash[ Index(((P5 *)_this)->atm_id, 2) ] = trpt->bup.ovals[5];
		now.accounts[ Index(((P5 *)_this)->account_id, 7) ].balance = trpt->bup.ovals[4];
		now.accounts[ Index(((P5 *)_this)->account_id, 7) ].reserved = trpt->bup.ovals[3];
		((P5 *)_this)->amount = trpt->bup.ovals[2];
		((P5 *)_this)->atm_id = trpt->bup.ovals[1];
		((P5 *)_this)->account_id = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 9);
		goto R999;
;
		
	case 67: // STATE 16
		goto R999;

	case 68: // STATE 14
		;
		((P5 *)_this)->granted = trpt->bup.oval;
		;
		goto R999;

	case 69: // STATE 18
		;
	/* 0 */	((P5 *)_this)->granted = trpt->bup.oval;
		;
		;
		goto R999;
;
		;
		
	case 71: // STATE 21
		;
		_m = unsend(now.commit_reply[ Index(((int)((P5 *)_this)->tx), 5) ]);
		;
		goto R999;

	case 72: // STATE 22
		;
		_m = unsend(now.dispense_request);
		;
		goto R999;
;
		;
		
	case 74: // STATE 25
		;
		_m = unsend(now.commit_reply[ Index(((int)((P5 *)_this)->tx), 5) ]);
		;
		goto R999;

	case 75: // STATE 31
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Watchdog */

	case 76: // STATE 7
		;
		now.transactions[ Index(((P4 *)_this)->tx, 5) ].status = trpt->bup.ovals[5];
		now.reserved_cash[ Index(((P4 *)_this)->atm_id, 2) ] = trpt->bup.ovals[4];
		now.accounts[ Index(((P4 *)_this)->account_id, 7) ].reserved = trpt->bup.ovals[3];
		((P4 *)_this)->amount = trpt->bup.ovals[2];
		((P4 *)_this)->atm_id = trpt->bup.ovals[1];
		((P4 *)_this)->account_id = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 6);
		goto R999;
;
		;
		
	case 78: // STATE 11
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Confirm_client */

	case 79: // STATE 1
		;
		_m = unsend(now.commit_request);
		;
		goto R999;

	case 80: // STATE 2
		;
	/* 0 */	((P3 *)_this)->tx = trpt->bup.ovals[1];
		XX = 1;
		unrecv(now.commit_reply[ Index(((int)((P3 *)_this)->tx), 5) ], XX-1, 0, trpt->bup.ovals[0], 1);
		;
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;
;
		;
		
	case 82: // STATE 6
		;
		_m = unsend(now.commit_request);
		;
		goto R999;

	case 83: // STATE 7
		;
	/* 0 */	((P3 *)_this)->tx = trpt->bup.ovals[1];
		XX = 1;
		unrecv(now.commit_reply[ Index(((int)((P3 *)_this)->tx), 5) ], XX-1, 0, trpt->bup.ovals[0], 1);
		;
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;

	case 84: // STATE 10
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Account_validation */

	case 85: // STATE 1
		;
		XX = 1;
		unrecv(now.bank_request, XX-1, 0, ((int)((P2 *)_this)->tx), 1);
		unrecv(now.bank_request, XX-1, 1, ((int)((P2 *)_this)->account_id), 0);
		unrecv(now.bank_request, XX-1, 2, ((int)((P2 *)_this)->atm_id), 0);
		unrecv(now.bank_request, XX-1, 3, ((P2 *)_this)->amount, 0);
		((P2 *)_this)->tx = trpt->bup.ovals[0];
		((P2 *)_this)->account_id = trpt->bup.ovals[1];
		((P2 *)_this)->atm_id = trpt->bup.ovals[2];
		((P2 *)_this)->amount = trpt->bup.ovals[3];
		;
		;
		ungrab_ints(trpt->bup.ovals, 4);
		goto R999;

	case 86: // STATE 2
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].status = trpt->bup.oval;
		;
		goto R999;
;
		;
		;
		;
		;
		;
		
	case 90: // STATE 7
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;
;
		;
		;
		;
		
	case 93: // STATE 11
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 95: // STATE 13
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 97: // STATE 16
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 99: // STATE 19
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;

	case 100: // STATE 21
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].reason = trpt->bup.oval;
		;
		goto R999;
;
		;
		;
		;
		
	case 103: // STATE 32
		;
		_m = unsend(now.pending_request);
		;
		goto R999;
;
		;
		;
		;
		
	case 106: // STATE 37
		;
		now.transactions[ Index(((P2 *)_this)->tx, 5) ].status = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 108: // STATE 42
		;
		now.checked_count = trpt->bup.oval;
		;
		goto R999;

	case 109: // STATE 46
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC ATM */

	case 110: // STATE 1
		;
		XX = 1;
		unrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 0, ((int)((P1 *)_this)->tx), 1);
		unrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 1, ((int)((P1 *)_this)->account_id), 0);
		unrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 2, ((int)((P1 *)_this)->atm_id), 0);
		unrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 3, ((P1 *)_this)->amount, 0);
		((P1 *)_this)->tx = trpt->bup.ovals[0];
		((P1 *)_this)->account_id = trpt->bup.ovals[1];
		((P1 *)_this)->atm_id = trpt->bup.ovals[2];
		((P1 *)_this)->amount = trpt->bup.ovals[3];
		;
		;
		ungrab_ints(trpt->bup.ovals, 4);
		goto R999;
;
		;
		
	case 112: // STATE 3
		;
		_m = unsend(now.bank_request);
		;
		goto R999;

	case 113: // STATE 7
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Withdraw_request */

	case 114: // STATE 7
		;
		now.transactions[ Index(((P0 *)_this)->tx, 5) ].reason = trpt->bup.ovals[4];
		now.transactions[ Index(((P0 *)_this)->tx, 5) ].status = trpt->bup.ovals[3];
		now.transactions[ Index(((P0 *)_this)->tx, 5) ].amount = trpt->bup.ovals[2];
		now.transactions[ Index(((P0 *)_this)->tx, 5) ].atm_id = trpt->bup.ovals[1];
		now.transactions[ Index(((P0 *)_this)->tx, 5) ].account_id = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 5);
		goto R999;
;
		;
		
	case 116: // STATE 11
		;
		_m = unsend(now.atm_request[ Index(((int)((P0 *)_this)->atm_id), 2) ]);
		;
		goto R999;

	case 117: // STATE 12
		;
		p_restor(II);
		;
		;
		goto R999;
	}

