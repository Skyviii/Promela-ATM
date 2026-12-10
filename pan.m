#define rand	pan_rand
#define pthread_equal(a,b)	((a)==(b))
#if defined(HAS_CODE) && defined(VERBOSE)
	#ifdef BFS_PAR
		bfs_printf("Pr: %d Tr: %d\n", II, t->forw);
	#else
		cpu_printf("Pr: %d Tr: %d\n", II, t->forw);
	#endif
#endif
	switch (t->forw) {
	default: Uerror("bad forward move");
	case 0:	/* if without executable clauses */
		continue;
	case 1: /* generic 'goto' or 'skip' */
		IfNotBlocked
		_m = 3; goto P999;
	case 2: /* generic 'else' */
		IfNotBlocked
		if (trpt->o_pm&1) continue;
		_m = 3; goto P999;

		 /* CLAIM cash_ok */
	case 3: // STATE 1 - _spin_nvr.tmp:19 - [(!(((((((atm_cash[0]>=0)&&(reserved_cash[0]>=0))&&(reserved_cash[0]<=atm_cash[0]))&&(atm_cash[1]>=0))&&(reserved_cash[1]>=0))&&(reserved_cash[1]<=atm_cash[1]))))] (6:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[11][1] = 1;
		if (!( !(((((((now.atm_cash[0]>=0)&&(now.reserved_cash[0]>=0))&&(now.reserved_cash[0]<=now.atm_cash[0]))&&(now.atm_cash[1]>=0))&&(now.reserved_cash[1]>=0))&&(now.reserved_cash[1]<=now.atm_cash[1])))))
			continue;
		/* merge: assert(!(!(((((((atm_cash[0]>=0)&&(reserved_cash[0]>=0))&&(reserved_cash[0]<=atm_cash[0]))&&(atm_cash[1]>=0))&&(reserved_cash[1]>=0))&&(reserved_cash[1]<=atm_cash[1])))))(0, 2, 6) */
		reached[11][2] = 1;
		spin_assert( !( !(((((((now.atm_cash[0]>=0)&&(now.reserved_cash[0]>=0))&&(now.reserved_cash[0]<=now.atm_cash[0]))&&(now.atm_cash[1]>=0))&&(now.reserved_cash[1]>=0))&&(now.reserved_cash[1]<=now.atm_cash[1])))), " !( !(((((((atm_cash[0]>=0)&&(reserved_cash[0]>=0))&&(reserved_cash[0]<=atm_cash[0]))&&(atm_cash[1]>=0))&&(reserved_cash[1]>=0))&&(reserved_cash[1]<=atm_cash[1]))))", II, tt, t);
		/* merge: .(goto)(0, 7, 6) */
		reached[11][7] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 4: // STATE 10 - _spin_nvr.tmp:24 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[11][10] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* CLAIM funds_ok */
	case 5: // STATE 1 - _spin_nvr.tmp:10 - [(!((((((((((accounts[0].balance>=0)&&(accounts[0].reserved>=0))&&(accounts[0].reserved<=accounts[0].balance))&&(((accounts[1].balance>=0)&&(accounts[1].reserved>=0))&&(accounts[1].reserved<=accounts[1].balance)))&&(((accounts[2].balance>=0)&&(accounts[2].reserved>=0))&&(accounts[2].reserved<=accounts[2].balance)))&&(((accounts[3].balance>=0)&&(accounts[3].reserved>=0))&&(accounts[3].reserved<=accounts[3].balance)))&&(((accounts[4].balance>=0)&&(accounts[4].reserved>=0))&&(accounts[4].reserved<=accounts[4].balance)))&&(((accounts[5].balance>=0)&&(accounts[5].reserved>=0))&&(accounts[5].reserved<=accounts[5].balance)))&&(((accounts[6].balance>=0)&&(accounts[6].reserved>=0))&&(accounts[6].reserved<=accounts[6].balance)))))] (6:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[10][1] = 1;
		if (!( !((((((((((now.accounts[0].balance>=0)&&(now.accounts[0].reserved>=0))&&(now.accounts[0].reserved<=now.accounts[0].balance))&&(((now.accounts[1].balance>=0)&&(now.accounts[1].reserved>=0))&&(now.accounts[1].reserved<=now.accounts[1].balance)))&&(((now.accounts[2].balance>=0)&&(now.accounts[2].reserved>=0))&&(now.accounts[2].reserved<=now.accounts[2].balance)))&&(((now.accounts[3].balance>=0)&&(now.accounts[3].reserved>=0))&&(now.accounts[3].reserved<=now.accounts[3].balance)))&&(((now.accounts[4].balance>=0)&&(now.accounts[4].reserved>=0))&&(now.accounts[4].reserved<=now.accounts[4].balance)))&&(((now.accounts[5].balance>=0)&&(now.accounts[5].reserved>=0))&&(now.accounts[5].reserved<=now.accounts[5].balance)))&&(((now.accounts[6].balance>=0)&&(now.accounts[6].reserved>=0))&&(now.accounts[6].reserved<=now.accounts[6].balance))))))
			continue;
		/* merge: assert(!(!((((((((((accounts[0].balance>=0)&&(accounts[0].reserved>=0))&&(accounts[0].reserved<=accounts[0].balance))&&(((accounts[1].balance>=0)&&(accounts[1].reserved>=0))&&(accounts[1].reserved<=accounts[1].balance)))&&(((accounts[2].balance>=0)&&(accounts[2].reserved>=0))&&(accounts[2].reserved<=accounts[2].balance)))&&(((accounts[3].balance>=0)&&(accounts[3].reserved>=0))&&(accounts[3].reserved<=accounts[3].balance)))&&(((accounts[4].balance>=0)&&(accounts[4].reserved>=0))&&(accounts[4].reserved<=accounts[4].balance)))&&(((accounts[5].balance>=0)&&(accounts[5].reserved>=0))&&(accounts[5].reserved<=accounts[5].balance)))&&(((accounts[6].balance>=0)&&(accounts[6].reserved>=0))&&(accounts[6].reserved<=accounts[6].balance))))))(0, 2, 6) */
		reached[10][2] = 1;
		spin_assert( !( !((((((((((now.accounts[0].balance>=0)&&(now.accounts[0].reserved>=0))&&(now.accounts[0].reserved<=now.accounts[0].balance))&&(((now.accounts[1].balance>=0)&&(now.accounts[1].reserved>=0))&&(now.accounts[1].reserved<=now.accounts[1].balance)))&&(((now.accounts[2].balance>=0)&&(now.accounts[2].reserved>=0))&&(now.accounts[2].reserved<=now.accounts[2].balance)))&&(((now.accounts[3].balance>=0)&&(now.accounts[3].reserved>=0))&&(now.accounts[3].reserved<=now.accounts[3].balance)))&&(((now.accounts[4].balance>=0)&&(now.accounts[4].reserved>=0))&&(now.accounts[4].reserved<=now.accounts[4].balance)))&&(((now.accounts[5].balance>=0)&&(now.accounts[5].reserved>=0))&&(now.accounts[5].reserved<=now.accounts[5].balance)))&&(((now.accounts[6].balance>=0)&&(now.accounts[6].reserved>=0))&&(now.accounts[6].reserved<=now.accounts[6].balance))))), " !( !((((((((((accounts[0].balance>=0)&&(accounts[0].reserved>=0))&&(accounts[0].reserved<=accounts[0].balance))&&(((accounts[1].balance>=0)&&(accounts[1].reserved>=0))&&(accounts[1].reserved<=accounts[1].balance)))&&(((accounts[2].balance>=0)&&(accounts[2].reserved>=0))&&(accounts[2].reserved<=accounts[2].balance)))&&(((accounts[3].balance>=0)&&(accounts[3].reserved>=0))&&(accounts[3].reserved<=accounts[3].balance)))&&(((accounts[4].balance>=0)&&(accounts[4].reserved>=0))&&(accounts[4].reserved<=accounts[4].balance)))&&(((accounts[5].balance>=0)&&(accounts[5].reserved>=0))&&(accounts[5].reserved<=accounts[5].balance)))&&(((accounts[6].balance>=0)&&(accounts[6].reserved>=0))&&(accounts[6].reserved<=accounts[6].balance)))))", II, tt, t);
		/* merge: .(goto)(0, 7, 6) */
		reached[10][7] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 6: // STATE 10 - _spin_nvr.tmp:15 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[10][10] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* CLAIM requests_checked */
	case 7: // STATE 1 - _spin_nvr.tmp:4 - [(!((checked_count==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[9][1] = 1;
		if (!( !((((int)now.checked_count)==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 6 - _spin_nvr.tmp:6 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported6 = 0;
			if (verbose && !reported6)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported6 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported6 = 0;
			if (verbose && !reported6)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported6 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[9][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC :init: */
	case 9: // STATE 1 - accounts.pml:25 - [accounts[0].owner = Bach] (0:22:15 - 1)
		IfNotBlocked
		reached[8][1] = 1;
		(trpt+1)->bup.ovals = grab_ints(15);
		(trpt+1)->bup.ovals[0] = now.accounts[0].owner;
		now.accounts[0].owner = 7;
#ifdef VAR_RANGES
		logval("accounts[0].owner", now.accounts[0].owner);
#endif
		;
		/* merge: accounts[0].balance = 1200(22, 2, 22) */
		reached[8][2] = 1;
		(trpt+1)->bup.ovals[1] = now.accounts[0].balance;
		now.accounts[0].balance = 1200;
#ifdef VAR_RANGES
		logval("accounts[0].balance", now.accounts[0].balance);
#endif
		;
		/* merge: accounts[1].owner = Khanh(22, 3, 22) */
		reached[8][3] = 1;
		(trpt+1)->bup.ovals[2] = now.accounts[1].owner;
		now.accounts[1].owner = 6;
#ifdef VAR_RANGES
		logval("accounts[1].owner", now.accounts[1].owner);
#endif
		;
		/* merge: accounts[1].balance = 800(22, 4, 22) */
		reached[8][4] = 1;
		(trpt+1)->bup.ovals[3] = now.accounts[1].balance;
		now.accounts[1].balance = 800;
#ifdef VAR_RANGES
		logval("accounts[1].balance", now.accounts[1].balance);
#endif
		;
		/* merge: accounts[2].owner = Vu(22, 5, 22) */
		reached[8][5] = 1;
		(trpt+1)->bup.ovals[4] = now.accounts[2].owner;
		now.accounts[2].owner = 5;
#ifdef VAR_RANGES
		logval("accounts[2].owner", now.accounts[2].owner);
#endif
		;
		/* merge: accounts[2].balance = 500(22, 6, 22) */
		reached[8][6] = 1;
		(trpt+1)->bup.ovals[5] = now.accounts[2].balance;
		now.accounts[2].balance = 500;
#ifdef VAR_RANGES
		logval("accounts[2].balance", now.accounts[2].balance);
#endif
		;
		/* merge: accounts[3].owner = Nguyen(22, 7, 22) */
		reached[8][7] = 1;
		(trpt+1)->bup.ovals[6] = now.accounts[3].owner;
		now.accounts[3].owner = 4;
#ifdef VAR_RANGES
		logval("accounts[3].owner", now.accounts[3].owner);
#endif
		;
		/* merge: accounts[3].balance = 2000(22, 8, 22) */
		reached[8][8] = 1;
		(trpt+1)->bup.ovals[7] = now.accounts[3].balance;
		now.accounts[3].balance = 2000;
#ifdef VAR_RANGES
		logval("accounts[3].balance", now.accounts[3].balance);
#endif
		;
		/* merge: accounts[4].owner = Hieu(22, 9, 22) */
		reached[8][9] = 1;
		(trpt+1)->bup.ovals[8] = now.accounts[4].owner;
		now.accounts[4].owner = 3;
#ifdef VAR_RANGES
		logval("accounts[4].owner", now.accounts[4].owner);
#endif
		;
		/* merge: accounts[4].balance = 300(22, 10, 22) */
		reached[8][10] = 1;
		(trpt+1)->bup.ovals[9] = now.accounts[4].balance;
		now.accounts[4].balance = 300;
#ifdef VAR_RANGES
		logval("accounts[4].balance", now.accounts[4].balance);
#endif
		;
		/* merge: accounts[5].owner = Phat(22, 11, 22) */
		reached[8][11] = 1;
		(trpt+1)->bup.ovals[10] = now.accounts[5].owner;
		now.accounts[5].owner = 2;
#ifdef VAR_RANGES
		logval("accounts[5].owner", now.accounts[5].owner);
#endif
		;
		/* merge: accounts[5].balance = 1500(22, 12, 22) */
		reached[8][12] = 1;
		(trpt+1)->bup.ovals[11] = now.accounts[5].balance;
		now.accounts[5].balance = 1500;
#ifdef VAR_RANGES
		logval("accounts[5].balance", now.accounts[5].balance);
#endif
		;
		/* merge: accounts[6].owner = Khoa(22, 13, 22) */
		reached[8][13] = 1;
		(trpt+1)->bup.ovals[12] = now.accounts[6].owner;
		now.accounts[6].owner = 1;
#ifdef VAR_RANGES
		logval("accounts[6].owner", now.accounts[6].owner);
#endif
		;
		/* merge: accounts[6].balance = 1000(22, 14, 22) */
		reached[8][14] = 1;
		(trpt+1)->bup.ovals[13] = now.accounts[6].balance;
		now.accounts[6].balance = 1000;
#ifdef VAR_RANGES
		logval("accounts[6].balance", now.accounts[6].balance);
#endif
		;
		/* merge: i = 0(22, 16, 22) */
		reached[8][16] = 1;
		(trpt+1)->bup.ovals[14] = ((int)((P8 *)_this)->i);
		((P8 *)_this)->i = 0;
#ifdef VAR_RANGES
		logval(":init::i", ((int)((P8 *)_this)->i));
#endif
		;
		/* merge: .(goto)(0, 23, 22) */
		reached[8][23] = 1;
		;
		_m = 3; goto P999; /* 15 */
	case 10: // STATE 17 - main.pml:11 - [((i<7))] (22:0:1 - 1)
		IfNotBlocked
		reached[8][17] = 1;
		if (!((((int)((P8 *)_this)->i)<7)))
			continue;
		/* merge: printf('[INIT] account=%d owner=%e balance=%d reserved=%d\\n',i,accounts[i].owner,accounts[i].balance,accounts[i].reserved)(22, 18, 22) */
		reached[8][18] = 1;
		Printf("[INIT] account=%d owner=%e balance=%d reserved=%d\n", ((int)((P8 *)_this)->i), now.accounts[ Index(((int)((P8 *)_this)->i), 7) ].owner, now.accounts[ Index(((int)((P8 *)_this)->i), 7) ].balance, now.accounts[ Index(((int)((P8 *)_this)->i), 7) ].reserved);
		/* merge: i = (i+1)(22, 19, 22) */
		reached[8][19] = 1;
		(trpt+1)->bup.oval = ((int)((P8 *)_this)->i);
		((P8 *)_this)->i = (((int)((P8 *)_this)->i)+1);
#ifdef VAR_RANGES
		logval(":init::i", ((int)((P8 *)_this)->i));
#endif
		;
		/* merge: .(goto)(0, 23, 22) */
		reached[8][23] = 1;
		;
		_m = 3; goto P999; /* 3 */
	case 11: // STATE 25 - main.pml:18 - [i = 0] (0:32:1 - 3)
		IfNotBlocked
		reached[8][25] = 1;
		(trpt+1)->bup.oval = ((int)((P8 *)_this)->i);
		((P8 *)_this)->i = 0;
#ifdef VAR_RANGES
		logval(":init::i", ((int)((P8 *)_this)->i));
#endif
		;
		/* merge: .(goto)(0, 33, 32) */
		reached[8][33] = 1;
		;
		_m = 3; goto P999; /* 1 */
	case 12: // STATE 26 - main.pml:20 - [((i<2))] (32:0:2 - 1)
		IfNotBlocked
		reached[8][26] = 1;
		if (!((((int)((P8 *)_this)->i)<2)))
			continue;
		/* merge: atm_cash[i] = 1000(32, 27, 32) */
		reached[8][27] = 1;
		(trpt+1)->bup.ovals = grab_ints(2);
		(trpt+1)->bup.ovals[0] = now.atm_cash[ Index(((int)((P8 *)_this)->i), 2) ];
		now.atm_cash[ Index(((P8 *)_this)->i, 2) ] = 1000;
#ifdef VAR_RANGES
		logval("atm_cash[:init::i]", now.atm_cash[ Index(((int)((P8 *)_this)->i), 2) ]);
#endif
		;
		/* merge: printf('[INIT] ATM=%d cash=%d reserved=%d\\n',i,atm_cash[i],reserved_cash[i])(32, 28, 32) */
		reached[8][28] = 1;
		Printf("[INIT] ATM=%d cash=%d reserved=%d\n", ((int)((P8 *)_this)->i), now.atm_cash[ Index(((int)((P8 *)_this)->i), 2) ], now.reserved_cash[ Index(((int)((P8 *)_this)->i), 2) ]);
		/* merge: i = (i+1)(32, 29, 32) */
		reached[8][29] = 1;
		(trpt+1)->bup.ovals[1] = ((int)((P8 *)_this)->i);
		((P8 *)_this)->i = (((int)((P8 *)_this)->i)+1);
#ifdef VAR_RANGES
		logval(":init::i", ((int)((P8 *)_this)->i));
#endif
		;
		/* merge: .(goto)(0, 33, 32) */
		reached[8][33] = 1;
		;
		_m = 3; goto P999; /* 4 */
	case 13: // STATE 35 - main.pml:27 - [(run ATM(0))] (0:0:0 - 3)
		IfNotBlocked
		reached[8][35] = 1;
		if (!(addproc(II, 1, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 36 - main.pml:28 - [(run ATM(1))] (0:0:0 - 1)
		IfNotBlocked
		reached[8][36] = 1;
		if (!(addproc(II, 1, 1, 1, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 15: // STATE 37 - main.pml:29 - [(run Account_validation())] (0:0:0 - 1)
		IfNotBlocked
		reached[8][37] = 1;
		if (!(addproc(II, 1, 2, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 16: // STATE 38 - main.pml:30 - [(run reserve_account_funds())] (0:0:0 - 1)
		IfNotBlocked
		reached[8][38] = 1;
		if (!(addproc(II, 1, 3, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 17: // STATE 39 - main.pml:31 - [(run reserve_ATM_cash())] (0:0:0 - 1)
		IfNotBlocked
		reached[8][39] = 1;
		if (!(addproc(II, 1, 4, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 18: // STATE 40 - main.pml:32 - [(run commit_transaction())] (0:0:0 - 1)
		IfNotBlocked
		reached[8][40] = 1;
		if (!(addproc(II, 1, 5, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 19: // STATE 41 - main.pml:33 - [(run ATM_Dispensing())] (0:0:0 - 1)
		IfNotBlocked
		reached[8][41] = 1;
		if (!(addproc(II, 1, 6, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 20: // STATE 42 - main.pml:34 - [(run Result_Confirmation())] (0:0:0 - 1)
		IfNotBlocked
		reached[8][42] = 1;
		if (!(addproc(II, 1, 7, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 21: // STATE 43 - main.pml:40 - [(run Withdraw_request(0,0,0,700))] (0:0:0 - 1)
		IfNotBlocked
		reached[8][43] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0, 700)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 22: // STATE 44 - main.pml:42 - [(run Withdraw_request(1,2,1,400))] (0:0:0 - 1)
		IfNotBlocked
		reached[8][44] = 1;
		if (!(addproc(II, 1, 0, 1, 2, 1, 400)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 23: // STATE 45 - main.pml:43 - [(run Withdraw_request(2,2,0,400))] (0:0:0 - 1)
		IfNotBlocked
		reached[8][45] = 1;
		if (!(addproc(II, 1, 0, 2, 2, 0, 400)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 24: // STATE 46 - main.pml:44 - [(run Withdraw_request(3,3,1,1000))] (0:0:0 - 1)
		IfNotBlocked
		reached[8][46] = 1;
		if (!(addproc(II, 1, 0, 3, 3, 1, 1000)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 25: // STATE 47 - main.pml:45 - [(run Withdraw_request(4,4,0,400))] (0:0:0 - 1)
		IfNotBlocked
		reached[8][47] = 1;
		if (!(addproc(II, 1, 0, 4, 4, 0, 400)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 26: // STATE 49 - main.pml:49 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[8][49] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Result_Confirmation */
	case 27: // STATE 1 - result.pml:28 - [dispense_result?tx,dispensed] (0:0:2 - 1)
		reached[7][1] = 1;
		if (q_zero(now.dispense_result))
		{	if (boq != now.dispense_result) continue;
		} else
		{	if (boq != -1) continue;
		}
		if (q_len(now.dispense_result) == 0) continue;

		XX=1;
		(trpt+1)->bup.ovals = grab_ints(2);
		(trpt+1)->bup.ovals[0] = ((int)((P7 *)_this)->tx);
		(trpt+1)->bup.ovals[1] = ((int)((P7 *)_this)->dispensed);
		;
		((P7 *)_this)->tx = qrecv(now.dispense_result, XX-1, 0, 0);
#ifdef VAR_RANGES
		logval("Result_Confirmation:tx", ((int)((P7 *)_this)->tx));
#endif
		;
		((P7 *)_this)->dispensed = qrecv(now.dispense_result, XX-1, 1, 1);
#ifdef VAR_RANGES
		logval("Result_Confirmation:dispensed", ((int)((P7 *)_this)->dispensed));
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.dispense_result);
			sprintf(simtmp, "%d", ((int)((P7 *)_this)->tx)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P7 *)_this)->dispensed)); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.dispense_result))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		_m = 4; goto P999; /* 0 */
	case 28: // STATE 2 - result.pml:30 - [account_id = transactions[tx].account_id] (0:0:1 - 1)
		IfNotBlocked
		reached[7][2] = 1;
		(trpt+1)->bup.oval = ((int)((P7 *)_this)->account_id);
		((P7 *)_this)->account_id = ((int)now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].account_id);
#ifdef VAR_RANGES
		logval("Result_Confirmation:account_id", ((int)((P7 *)_this)->account_id));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 29: // STATE 3 - result.pml:33 - [((dispensed==1))] (0:0:1 - 1)
		IfNotBlocked
		reached[7][3] = 1;
		if (!((((int)((P7 *)_this)->dispensed)==1)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: dispensed */  (trpt+1)->bup.oval = ((P7 *)_this)->dispensed;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P7 *)_this)->dispensed = 0;
		_m = 3; goto P999; /* 0 */
	case 30: // STATE 4 - result.pml:35 - [transactions[tx].status = COMPLETED] (0:15:1 - 1)
		IfNotBlocked
		reached[7][4] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P7 *)_this)->tx, 7) ].status = 9;
#ifdef VAR_RANGES
		logval("transactions[Result_Confirmation:tx].status", now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].status);
#endif
		;
		/* merge: printf('[TX %d] COMPLETED - Cash dispensed successfully\\n',tx)(15, 6, 15) */
		reached[7][6] = 1;
		Printf("[TX %d] COMPLETED - Cash dispensed successfully\n", ((int)((P7 *)_this)->tx));
		/* merge: .(goto)(0, 14, 15) */
		reached[7][14] = 1;
		;
		/* merge: .(goto)(0, 16, 15) */
		reached[7][16] = 1;
		;
		_m = 3; goto P999; /* 3 */
	case 31: // STATE 7 - result.pml:39 - [((dispensed==0))] (0:0:1 - 1)
		IfNotBlocked
		reached[7][7] = 1;
		if (!((((int)((P7 *)_this)->dispensed)==0)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: dispensed */  (trpt+1)->bup.oval = ((P7 *)_this)->dispensed;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P7 *)_this)->dispensed = 0;
		_m = 3; goto P999; /* 0 */
	case 32: // STATE 8 - result.pml:41 - [accounts[account_id].balance = (accounts[account_id].balance+transactions[tx].amount)] (0:15:3 - 1)
		IfNotBlocked
		reached[7][8] = 1;
		(trpt+1)->bup.ovals = grab_ints(3);
		(trpt+1)->bup.ovals[0] = now.accounts[ Index(((int)((P7 *)_this)->account_id), 7) ].balance;
		now.accounts[ Index(((P7 *)_this)->account_id, 7) ].balance = (now.accounts[ Index(((int)((P7 *)_this)->account_id), 7) ].balance+now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].amount);
#ifdef VAR_RANGES
		logval("accounts[Result_Confirmation:account_id].balance", now.accounts[ Index(((int)((P7 *)_this)->account_id), 7) ].balance);
#endif
		;
		/* merge: atm_cash[transactions[tx].atm_id] = (atm_cash[transactions[tx].atm_id]+transactions[tx].amount)(15, 9, 15) */
		reached[7][9] = 1;
		(trpt+1)->bup.ovals[1] = now.atm_cash[ Index(((int)now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].atm_id), 2) ];
		now.atm_cash[ Index(now.transactions[ Index(((P7 *)_this)->tx, 7) ].atm_id, 2) ] = (now.atm_cash[ Index(((int)now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].atm_id), 2) ]+now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].amount);
#ifdef VAR_RANGES
		logval("atm_cash[transactions[Result_Confirmation:tx].atm_id]", now.atm_cash[ Index(((int)now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].atm_id), 2) ]);
#endif
		;
		/* merge: transactions[tx].status = REFUNDED(15, 10, 15) */
		reached[7][10] = 1;
		(trpt+1)->bup.ovals[2] = now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P7 *)_this)->tx, 7) ].status = 8;
#ifdef VAR_RANGES
		logval("transactions[Result_Confirmation:tx].status", now.transactions[ Index(((int)((P7 *)_this)->tx), 7) ].status);
#endif
		;
		/* merge: printf('[TX %d] REFUNDED - Cash not dispensed, balance restored\\n',tx)(15, 12, 15) */
		reached[7][12] = 1;
		Printf("[TX %d] REFUNDED - Cash not dispensed, balance restored\n", ((int)((P7 *)_this)->tx));
		/* merge: .(goto)(0, 14, 15) */
		reached[7][14] = 1;
		;
		/* merge: .(goto)(0, 16, 15) */
		reached[7][16] = 1;
		;
		_m = 3; goto P999; /* 5 */
	case 33: // STATE 18 - result.pml:53 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[7][18] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC ATM_Dispensing */
	case 34: // STATE 1 - result.pml:9 - [dispense_request?tx,account_id,atm_id,amount] (0:0:6 - 1)
		reached[6][1] = 1;
		if (q_zero(now.dispense_request))
		{	if (boq != now.dispense_request) continue;
		} else
		{	if (boq != -1) continue;
		}
		if (q_len(now.dispense_request) == 0) continue;

		XX=1;
		(trpt+1)->bup.ovals = grab_ints(6);
		(trpt+1)->bup.ovals[0] = ((int)((P6 *)_this)->tx);
		(trpt+1)->bup.ovals[1] = ((int)((P6 *)_this)->account_id);
		(trpt+1)->bup.ovals[2] = ((int)((P6 *)_this)->atm_id);
		(trpt+1)->bup.ovals[3] = ((P6 *)_this)->amount;
		;
		((P6 *)_this)->tx = qrecv(now.dispense_request, XX-1, 0, 0);
#ifdef VAR_RANGES
		logval("ATM_Dispensing:tx", ((int)((P6 *)_this)->tx));
#endif
		;
		((P6 *)_this)->account_id = qrecv(now.dispense_request, XX-1, 1, 0);
#ifdef VAR_RANGES
		logval("ATM_Dispensing:account_id", ((int)((P6 *)_this)->account_id));
#endif
		;
		((P6 *)_this)->atm_id = qrecv(now.dispense_request, XX-1, 2, 0);
#ifdef VAR_RANGES
		logval("ATM_Dispensing:atm_id", ((int)((P6 *)_this)->atm_id));
#endif
		;
		((P6 *)_this)->amount = qrecv(now.dispense_request, XX-1, 3, 1);
#ifdef VAR_RANGES
		logval("ATM_Dispensing:amount", ((P6 *)_this)->amount);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.dispense_request);
			sprintf(simtmp, "%d", ((int)((P6 *)_this)->tx)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P6 *)_this)->account_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P6 *)_this)->atm_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((P6 *)_this)->amount); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.dispense_request))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		if (TstOnly) return 1; /* TT */
		/* dead 2: account_id */  (trpt+1)->bup.ovals[4] = ((P6 *)_this)->account_id;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P6 *)_this)->account_id = 0;
		if (TstOnly) return 1; /* TT */
		/* dead 2: amount */  (trpt+1)->bup.ovals[5] = ((P6 *)_this)->amount;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P6 *)_this)->amount = 0;
		_m = 4; goto P999; /* 0 */
	case 35: // STATE 2 - result.pml:11 - [printf('[TX %d] ATM %d: Checking dispensing result...\\n',tx,atm_id)] (0:0:0 - 1)
		IfNotBlocked
		reached[6][2] = 1;
		Printf("[TX %d] ATM %d: Checking dispensing result...\n", ((int)((P6 *)_this)->tx), ((int)((P6 *)_this)->atm_id));
		_m = 3; goto P999; /* 0 */
	case 36: // STATE 3 - result.pml:14 - [dispensed = 1] (0:0:1 - 1)
		IfNotBlocked
		reached[6][3] = 1;
		(trpt+1)->bup.oval = ((int)((P6 *)_this)->dispensed);
		((P6 *)_this)->dispensed = 1;
#ifdef VAR_RANGES
		logval("ATM_Dispensing:dispensed", ((int)((P6 *)_this)->dispensed));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 37: // STATE 4 - result.pml:15 - [dispensed = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[6][4] = 1;
		(trpt+1)->bup.oval = ((int)((P6 *)_this)->dispensed);
		((P6 *)_this)->dispensed = 0;
#ifdef VAR_RANGES
		logval("ATM_Dispensing:dispensed", ((int)((P6 *)_this)->dispensed));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 38: // STATE 7 - result.pml:18 - [dispense_result!tx,dispensed] (0:0:0 - 3)
		IfNotBlocked
		reached[6][7] = 1;
		if (q_full(now.dispense_result))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.dispense_result);
		sprintf(simtmp, "%d", ((int)((P6 *)_this)->tx)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P6 *)_this)->dispensed)); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.dispense_result, 0, ((int)((P6 *)_this)->tx), ((int)((P6 *)_this)->dispensed), 0, 0, 2);
		if (q_zero(now.dispense_result)) { boq = now.dispense_result; };
		_m = 2; goto P999; /* 0 */
	case 39: // STATE 11 - result.pml:20 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[6][11] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC commit_transaction */
	case 40: // STATE 1 - reserve_request.pml:82 - [transaction_reserve?tx,account_id,atm_id,amount] (0:0:4 - 1)
		reached[5][1] = 1;
		if (q_zero(now.transaction_reserve))
		{	if (boq != now.transaction_reserve) continue;
		} else
		{	if (boq != -1) continue;
		}
		if (q_len(now.transaction_reserve) == 0) continue;

		XX=1;
		(trpt+1)->bup.ovals = grab_ints(4);
		(trpt+1)->bup.ovals[0] = ((int)((P5 *)_this)->tx);
		(trpt+1)->bup.ovals[1] = ((int)((P5 *)_this)->account_id);
		(trpt+1)->bup.ovals[2] = ((int)((P5 *)_this)->atm_id);
		(trpt+1)->bup.ovals[3] = ((P5 *)_this)->amount;
		;
		((P5 *)_this)->tx = qrecv(now.transaction_reserve, XX-1, 0, 0);
#ifdef VAR_RANGES
		logval("commit_transaction:tx", ((int)((P5 *)_this)->tx));
#endif
		;
		((P5 *)_this)->account_id = qrecv(now.transaction_reserve, XX-1, 1, 0);
#ifdef VAR_RANGES
		logval("commit_transaction:account_id", ((int)((P5 *)_this)->account_id));
#endif
		;
		((P5 *)_this)->atm_id = qrecv(now.transaction_reserve, XX-1, 2, 0);
#ifdef VAR_RANGES
		logval("commit_transaction:atm_id", ((int)((P5 *)_this)->atm_id));
#endif
		;
		((P5 *)_this)->amount = qrecv(now.transaction_reserve, XX-1, 3, 1);
#ifdef VAR_RANGES
		logval("commit_transaction:amount", ((P5 *)_this)->amount);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.transaction_reserve);
			sprintf(simtmp, "%d", ((int)((P5 *)_this)->tx)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P5 *)_this)->account_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P5 *)_this)->atm_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((P5 *)_this)->amount); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.transaction_reserve))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		_m = 4; goto P999; /* 0 */
	case 41: // STATE 2 - reserve_request.pml:86 - [accounts[account_id].reserved = (accounts[account_id].reserved-amount)] (0:9:5 - 1)
		IfNotBlocked
		reached[5][2] = 1;
		(trpt+1)->bup.ovals = grab_ints(5);
		(trpt+1)->bup.ovals[0] = now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].reserved;
		now.accounts[ Index(((P5 *)_this)->account_id, 7) ].reserved = (now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].reserved-((P5 *)_this)->amount);
#ifdef VAR_RANGES
		logval("accounts[commit_transaction:account_id].reserved", now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].reserved);
#endif
		;
		/* merge: accounts[account_id].balance = (accounts[account_id].balance-amount)(9, 3, 9) */
		reached[5][3] = 1;
		(trpt+1)->bup.ovals[1] = now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].balance;
		now.accounts[ Index(((P5 *)_this)->account_id, 7) ].balance = (now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].balance-((P5 *)_this)->amount);
#ifdef VAR_RANGES
		logval("accounts[commit_transaction:account_id].balance", now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].balance);
#endif
		;
		/* merge: reserved_cash[atm_id] = (reserved_cash[atm_id]-amount)(9, 4, 9) */
		reached[5][4] = 1;
		(trpt+1)->bup.ovals[2] = now.reserved_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ];
		now.reserved_cash[ Index(((P5 *)_this)->atm_id, 2) ] = (now.reserved_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ]-((P5 *)_this)->amount);
#ifdef VAR_RANGES
		logval("reserved_cash[commit_transaction:atm_id]", now.reserved_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ]);
#endif
		;
		/* merge: atm_cash[atm_id] = (atm_cash[atm_id]-amount)(9, 5, 9) */
		reached[5][5] = 1;
		(trpt+1)->bup.ovals[3] = now.atm_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ];
		now.atm_cash[ Index(((P5 *)_this)->atm_id, 2) ] = (now.atm_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ]-((P5 *)_this)->amount);
#ifdef VAR_RANGES
		logval("atm_cash[commit_transaction:atm_id]", now.atm_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ]);
#endif
		;
		/* merge: transactions[tx].status = COMMITTED(9, 6, 9) */
		reached[5][6] = 1;
		(trpt+1)->bup.ovals[4] = now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P5 *)_this)->tx, 7) ].status = 11;
#ifdef VAR_RANGES
		logval("transactions[commit_transaction:tx].status", now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].status);
#endif
		;
		_m = 3; goto P999; /* 4 */
	case 42: // STATE 8 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[5][8] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P5 *)_this)->tx), ((int)now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 43: // STATE 10 - reserve_request.pml:96 - [dispense_request!tx,account_id,atm_id,amount] (0:0:0 - 1)
		IfNotBlocked
		reached[5][10] = 1;
		if (q_full(now.dispense_request))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.dispense_request);
		sprintf(simtmp, "%d", ((int)((P5 *)_this)->tx)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P5 *)_this)->account_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P5 *)_this)->atm_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((P5 *)_this)->amount); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.dispense_request, 0, ((int)((P5 *)_this)->tx), ((int)((P5 *)_this)->account_id), ((int)((P5 *)_this)->atm_id), ((P5 *)_this)->amount, 4);
		if (q_zero(now.dispense_request)) { boq = now.dispense_request; };
		_m = 2; goto P999; /* 0 */
	case 44: // STATE 11 - reserve_request.pml:99 - [accounts[account_id].reserved = (accounts[account_id].reserved-amount)] (0:0:1 - 1)
		IfNotBlocked
		reached[5][11] = 1;
		(trpt+1)->bup.oval = now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].reserved;
		now.accounts[ Index(((P5 *)_this)->account_id, 7) ].reserved = (now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].reserved-((P5 *)_this)->amount);
#ifdef VAR_RANGES
		logval("accounts[commit_transaction:account_id].reserved", now.accounts[ Index(((int)((P5 *)_this)->account_id), 7) ].reserved);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 45: // STATE 12 - reserve_request.pml:100 - [reserved_cash[atm_id] = (reserved_cash[atm_id]-amount)] (0:0:1 - 1)
		IfNotBlocked
		reached[5][12] = 1;
		(trpt+1)->bup.oval = now.reserved_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ];
		now.reserved_cash[ Index(((P5 *)_this)->atm_id, 2) ] = (now.reserved_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ]-((P5 *)_this)->amount);
#ifdef VAR_RANGES
		logval("reserved_cash[commit_transaction:atm_id]", now.reserved_cash[ Index(((int)((P5 *)_this)->atm_id), 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 46: // STATE 13 - reserve_request.pml:101 - [transactions[tx].status = CANCELLED] (0:0:1 - 1)
		IfNotBlocked
		reached[5][13] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P5 *)_this)->tx, 7) ].status = 10;
#ifdef VAR_RANGES
		logval("transactions[commit_transaction:tx].status", now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].status);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 47: // STATE 14 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[5][14] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P5 *)_this)->tx), ((int)now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P5 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 48: // STATE 21 - reserve_request.pml:105 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[5][21] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC reserve_ATM_cash */
	case 49: // STATE 1 - reserve_request.pml:52 - [reserve_cash?tx,account_id,atm_id,amount] (0:0:4 - 1)
		reached[4][1] = 1;
		if (q_zero(now.reserve_cash))
		{	if (boq != now.reserve_cash) continue;
		} else
		{	if (boq != -1) continue;
		}
		if (q_len(now.reserve_cash) == 0) continue;

		XX=1;
		(trpt+1)->bup.ovals = grab_ints(4);
		(trpt+1)->bup.ovals[0] = ((int)((P4 *)_this)->tx);
		(trpt+1)->bup.ovals[1] = ((int)((P4 *)_this)->account_id);
		(trpt+1)->bup.ovals[2] = ((int)((P4 *)_this)->atm_id);
		(trpt+1)->bup.ovals[3] = ((P4 *)_this)->amount;
		;
		((P4 *)_this)->tx = qrecv(now.reserve_cash, XX-1, 0, 0);
#ifdef VAR_RANGES
		logval("reserve_ATM_cash:tx", ((int)((P4 *)_this)->tx));
#endif
		;
		((P4 *)_this)->account_id = qrecv(now.reserve_cash, XX-1, 1, 0);
#ifdef VAR_RANGES
		logval("reserve_ATM_cash:account_id", ((int)((P4 *)_this)->account_id));
#endif
		;
		((P4 *)_this)->atm_id = qrecv(now.reserve_cash, XX-1, 2, 0);
#ifdef VAR_RANGES
		logval("reserve_ATM_cash:atm_id", ((int)((P4 *)_this)->atm_id));
#endif
		;
		((P4 *)_this)->amount = qrecv(now.reserve_cash, XX-1, 3, 1);
#ifdef VAR_RANGES
		logval("reserve_ATM_cash:amount", ((P4 *)_this)->amount);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.reserve_cash);
			sprintf(simtmp, "%d", ((int)((P4 *)_this)->tx)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P4 *)_this)->account_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P4 *)_this)->atm_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((P4 *)_this)->amount); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.reserve_cash))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		_m = 4; goto P999; /* 0 */
	case 50: // STATE 2 - reserve_request.pml:55 - [((amount<=(atm_cash[atm_id]-reserved_cash[atm_id])))] (22:0:2 - 1)
		IfNotBlocked
		reached[4][2] = 1;
		if (!((((P4 *)_this)->amount<=(now.atm_cash[ Index(((int)((P4 *)_this)->atm_id), 2) ]-now.reserved_cash[ Index(((int)((P4 *)_this)->atm_id), 2) ]))))
			continue;
		/* merge: reserved_cash[atm_id] = (reserved_cash[atm_id]+amount)(22, 3, 22) */
		reached[4][3] = 1;
		(trpt+1)->bup.ovals = grab_ints(2);
		(trpt+1)->bup.ovals[0] = now.reserved_cash[ Index(((int)((P4 *)_this)->atm_id), 2) ];
		now.reserved_cash[ Index(((P4 *)_this)->atm_id, 2) ] = (now.reserved_cash[ Index(((int)((P4 *)_this)->atm_id), 2) ]+((P4 *)_this)->amount);
#ifdef VAR_RANGES
		logval("reserved_cash[reserve_ATM_cash:atm_id]", now.reserved_cash[ Index(((int)((P4 *)_this)->atm_id), 2) ]);
#endif
		;
		/* merge: success = 1(22, 4, 22) */
		reached[4][4] = 1;
		(trpt+1)->bup.ovals[1] = ((int)((P4 *)_this)->success);
		((P4 *)_this)->success = 1;
#ifdef VAR_RANGES
		logval("reserve_ATM_cash:success", ((int)((P4 *)_this)->success));
#endif
		;
		/* merge: .(goto)(22, 8, 22) */
		reached[4][8] = 1;
		;
		_m = 3; goto P999; /* 3 */
	case 51: // STATE 8 - reserve_request.pml:61 - [.(goto)] (0:22:0 - 2)
		IfNotBlocked
		reached[4][8] = 1;
		;
		_m = 3; goto P999; /* 0 */
	case 52: // STATE 6 - reserve_request.pml:59 - [success = 0] (0:22:1 - 1)
		IfNotBlocked
		reached[4][6] = 1;
		(trpt+1)->bup.oval = ((int)((P4 *)_this)->success);
		((P4 *)_this)->success = 0;
#ifdef VAR_RANGES
		logval("reserve_ATM_cash:success", ((int)((P4 *)_this)->success));
#endif
		;
		/* merge: .(goto)(22, 8, 22) */
		reached[4][8] = 1;
		;
		_m = 3; goto P999; /* 1 */
	case 53: // STATE 10 - reserve_request.pml:64 - [(success)] (0:0:1 - 1)
		IfNotBlocked
		reached[4][10] = 1;
		if (!(((int)((P4 *)_this)->success)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: success */  (trpt+1)->bup.oval = ((P4 *)_this)->success;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P4 *)_this)->success = 0;
		_m = 3; goto P999; /* 0 */
	case 54: // STATE 11 - reserve_request.pml:65 - [transactions[tx].status = RESERVED] (0:0:1 - 1)
		IfNotBlocked
		reached[4][11] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P4 *)_this)->tx, 7) ].status = 13;
#ifdef VAR_RANGES
		logval("transactions[reserve_ATM_cash:tx].status", now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].status);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 55: // STATE 12 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[4][12] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P4 *)_this)->tx), ((int)now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 56: // STATE 14 - reserve_request.pml:67 - [transaction_reserve!tx,account_id,atm_id,amount] (0:0:0 - 1)
		IfNotBlocked
		reached[4][14] = 1;
		if (q_full(now.transaction_reserve))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.transaction_reserve);
		sprintf(simtmp, "%d", ((int)((P4 *)_this)->tx)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P4 *)_this)->account_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P4 *)_this)->atm_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((P4 *)_this)->amount); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.transaction_reserve, 0, ((int)((P4 *)_this)->tx), ((int)((P4 *)_this)->account_id), ((int)((P4 *)_this)->atm_id), ((P4 *)_this)->amount, 4);
		if (q_zero(now.transaction_reserve)) { boq = now.transaction_reserve; };
		_m = 2; goto P999; /* 0 */
	case 57: // STATE 16 - reserve_request.pml:69 - [accounts[account_id].reserved = (accounts[account_id].reserved-amount)] (0:0:1 - 1)
		IfNotBlocked
		reached[4][16] = 1;
		(trpt+1)->bup.oval = now.accounts[ Index(((int)((P4 *)_this)->account_id), 7) ].reserved;
		now.accounts[ Index(((P4 *)_this)->account_id, 7) ].reserved = (now.accounts[ Index(((int)((P4 *)_this)->account_id), 7) ].reserved-((P4 *)_this)->amount);
#ifdef VAR_RANGES
		logval("accounts[reserve_ATM_cash:account_id].reserved", now.accounts[ Index(((int)((P4 *)_this)->account_id), 7) ].reserved);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 58: // STATE 17 - reserve_request.pml:70 - [transactions[tx].status = REJECTED] (0:0:1 - 1)
		IfNotBlocked
		reached[4][17] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P4 *)_this)->tx, 7) ].status = 12;
#ifdef VAR_RANGES
		logval("transactions[reserve_ATM_cash:tx].status", now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].status);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 59: // STATE 18 - reserve_request.pml:71 - [transactions[tx].reason = INSUFFICIENT_CASH] (0:0:1 - 1)
		IfNotBlocked
		reached[4][18] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P4 *)_this)->tx, 7) ].reason = 16;
#ifdef VAR_RANGES
		logval("transactions[reserve_ATM_cash:tx].reason", now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 60: // STATE 19 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[4][19] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P4 *)_this)->tx), ((int)now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P4 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 61: // STATE 21 - reserve_request.pml:73 - [printf('[TX %d] Released account funds\\n',tx)] (0:0:0 - 1)
		IfNotBlocked
		reached[4][21] = 1;
		Printf("[TX %d] Released account funds\n", ((int)((P4 *)_this)->tx));
		_m = 3; goto P999; /* 0 */
	case 62: // STATE 27 - reserve_request.pml:76 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[4][27] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC reserve_account_funds */
	case 63: // STATE 1 - reserve_request.pml:23 - [pending_request?tx,account_id,atm_id,amount] (0:0:4 - 1)
		reached[3][1] = 1;
		if (q_zero(now.pending_request))
		{	if (boq != now.pending_request) continue;
		} else
		{	if (boq != -1) continue;
		}
		if (q_len(now.pending_request) == 0) continue;

		XX=1;
		(trpt+1)->bup.ovals = grab_ints(4);
		(trpt+1)->bup.ovals[0] = ((int)((P3 *)_this)->tx);
		(trpt+1)->bup.ovals[1] = ((int)((P3 *)_this)->account_id);
		(trpt+1)->bup.ovals[2] = ((int)((P3 *)_this)->atm_id);
		(trpt+1)->bup.ovals[3] = ((P3 *)_this)->amount;
		;
		((P3 *)_this)->tx = qrecv(now.pending_request, XX-1, 0, 0);
#ifdef VAR_RANGES
		logval("reserve_account_funds:tx", ((int)((P3 *)_this)->tx));
#endif
		;
		((P3 *)_this)->account_id = qrecv(now.pending_request, XX-1, 1, 0);
#ifdef VAR_RANGES
		logval("reserve_account_funds:account_id", ((int)((P3 *)_this)->account_id));
#endif
		;
		((P3 *)_this)->atm_id = qrecv(now.pending_request, XX-1, 2, 0);
#ifdef VAR_RANGES
		logval("reserve_account_funds:atm_id", ((int)((P3 *)_this)->atm_id));
#endif
		;
		((P3 *)_this)->amount = qrecv(now.pending_request, XX-1, 3, 1);
#ifdef VAR_RANGES
		logval("reserve_account_funds:amount", ((P3 *)_this)->amount);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.pending_request);
			sprintf(simtmp, "%d", ((int)((P3 *)_this)->tx)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P3 *)_this)->account_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P3 *)_this)->atm_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((P3 *)_this)->amount); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.pending_request))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		_m = 4; goto P999; /* 0 */
	case 64: // STATE 2 - reserve_request.pml:26 - [((amount<=(accounts[account_id].balance-accounts[account_id].reserved)))] (18:0:2 - 1)
		IfNotBlocked
		reached[3][2] = 1;
		if (!((((P3 *)_this)->amount<=(now.accounts[ Index(((int)((P3 *)_this)->account_id), 7) ].balance-now.accounts[ Index(((int)((P3 *)_this)->account_id), 7) ].reserved))))
			continue;
		/* merge: accounts[account_id].reserved = (accounts[account_id].reserved+amount)(18, 3, 18) */
		reached[3][3] = 1;
		(trpt+1)->bup.ovals = grab_ints(2);
		(trpt+1)->bup.ovals[0] = now.accounts[ Index(((int)((P3 *)_this)->account_id), 7) ].reserved;
		now.accounts[ Index(((P3 *)_this)->account_id, 7) ].reserved = (now.accounts[ Index(((int)((P3 *)_this)->account_id), 7) ].reserved+((P3 *)_this)->amount);
#ifdef VAR_RANGES
		logval("accounts[reserve_account_funds:account_id].reserved", now.accounts[ Index(((int)((P3 *)_this)->account_id), 7) ].reserved);
#endif
		;
		/* merge: success = 1(18, 4, 18) */
		reached[3][4] = 1;
		(trpt+1)->bup.ovals[1] = ((int)((P3 *)_this)->success);
		((P3 *)_this)->success = 1;
#ifdef VAR_RANGES
		logval("reserve_account_funds:success", ((int)((P3 *)_this)->success));
#endif
		;
		/* merge: .(goto)(18, 8, 18) */
		reached[3][8] = 1;
		;
		_m = 3; goto P999; /* 3 */
	case 65: // STATE 8 - reserve_request.pml:32 - [.(goto)] (0:18:0 - 2)
		IfNotBlocked
		reached[3][8] = 1;
		;
		_m = 3; goto P999; /* 0 */
	case 66: // STATE 6 - reserve_request.pml:30 - [success = 0] (0:18:1 - 1)
		IfNotBlocked
		reached[3][6] = 1;
		(trpt+1)->bup.oval = ((int)((P3 *)_this)->success);
		((P3 *)_this)->success = 0;
#ifdef VAR_RANGES
		logval("reserve_account_funds:success", ((int)((P3 *)_this)->success));
#endif
		;
		/* merge: .(goto)(18, 8, 18) */
		reached[3][8] = 1;
		;
		_m = 3; goto P999; /* 1 */
	case 67: // STATE 10 - reserve_request.pml:35 - [(success)] (12:0:1 - 1)
		IfNotBlocked
		reached[3][10] = 1;
		if (!(((int)((P3 *)_this)->success)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: success */  (trpt+1)->bup.oval = ((P3 *)_this)->success;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P3 *)_this)->success = 0;
		/* merge: printf('[TX %d] Account funds reserved\\n',tx)(0, 11, 12) */
		reached[3][11] = 1;
		Printf("[TX %d] Account funds reserved\n", ((int)((P3 *)_this)->tx));
		_m = 3; goto P999; /* 1 */
	case 68: // STATE 12 - reserve_request.pml:37 - [reserve_cash!tx,account_id,atm_id,amount] (0:0:0 - 1)
		IfNotBlocked
		reached[3][12] = 1;
		if (q_full(now.reserve_cash))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.reserve_cash);
		sprintf(simtmp, "%d", ((int)((P3 *)_this)->tx)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P3 *)_this)->account_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P3 *)_this)->atm_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((P3 *)_this)->amount); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.reserve_cash, 0, ((int)((P3 *)_this)->tx), ((int)((P3 *)_this)->account_id), ((int)((P3 *)_this)->atm_id), ((P3 *)_this)->amount, 4);
		if (q_zero(now.reserve_cash)) { boq = now.reserve_cash; };
		_m = 2; goto P999; /* 0 */
	case 69: // STATE 14 - reserve_request.pml:39 - [transactions[tx].status = REJECTED] (0:0:1 - 1)
		IfNotBlocked
		reached[3][14] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P3 *)_this)->tx, 7) ].status = 12;
#ifdef VAR_RANGES
		logval("transactions[reserve_account_funds:tx].status", now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].status);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 70: // STATE 15 - reserve_request.pml:40 - [transactions[tx].reason = INSUFFICIENT_FUNDS] (0:0:1 - 1)
		IfNotBlocked
		reached[3][15] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P3 *)_this)->tx, 7) ].reason = 17;
#ifdef VAR_RANGES
		logval("transactions[reserve_account_funds:tx].reason", now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 71: // STATE 16 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[3][16] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P3 *)_this)->tx), ((int)now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P3 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 72: // STATE 23 - reserve_request.pml:44 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[3][23] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Account_validation */
	case 73: // STATE 1 - pending_state.pml:87 - [bank_request?tx,account_id,atm_id,amount] (0:0:4 - 1)
		reached[2][1] = 1;
		if (q_zero(now.bank_request))
		{	if (boq != now.bank_request) continue;
		} else
		{	if (boq != -1) continue;
		}
		if (q_len(now.bank_request) == 0) continue;

		XX=1;
		(trpt+1)->bup.ovals = grab_ints(4);
		(trpt+1)->bup.ovals[0] = ((int)((P2 *)_this)->tx);
		(trpt+1)->bup.ovals[1] = ((int)((P2 *)_this)->account_id);
		(trpt+1)->bup.ovals[2] = ((int)((P2 *)_this)->atm_id);
		(trpt+1)->bup.ovals[3] = ((P2 *)_this)->amount;
		;
		((P2 *)_this)->tx = qrecv(now.bank_request, XX-1, 0, 0);
#ifdef VAR_RANGES
		logval("Account_validation:tx", ((int)((P2 *)_this)->tx));
#endif
		;
		((P2 *)_this)->account_id = qrecv(now.bank_request, XX-1, 1, 0);
#ifdef VAR_RANGES
		logval("Account_validation:account_id", ((int)((P2 *)_this)->account_id));
#endif
		;
		((P2 *)_this)->atm_id = qrecv(now.bank_request, XX-1, 2, 0);
#ifdef VAR_RANGES
		logval("Account_validation:atm_id", ((int)((P2 *)_this)->atm_id));
#endif
		;
		((P2 *)_this)->amount = qrecv(now.bank_request, XX-1, 3, 1);
#ifdef VAR_RANGES
		logval("Account_validation:amount", ((P2 *)_this)->amount);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.bank_request);
			sprintf(simtmp, "%d", ((int)((P2 *)_this)->tx)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P2 *)_this)->account_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P2 *)_this)->atm_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((P2 *)_this)->amount); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.bank_request))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		_m = 4; goto P999; /* 0 */
	case 74: // STATE 2 - pending_state.pml:88 - [transactions[tx].status = PENDING] (0:0:1 - 1)
		IfNotBlocked
		reached[2][2] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].status = 14;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].status", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].status);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 75: // STATE 3 - pending_state.pml:89 - [printf('[TX %d] Bank received request; validation started\\n',tx)] (0:0:0 - 1)
		IfNotBlocked
		reached[2][3] = 1;
		Printf("[TX %d] Bank received request; validation started\n", ((int)((P2 *)_this)->tx));
		_m = 3; goto P999; /* 0 */
	case 76: // STATE 4 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[2][4] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P2 *)_this)->tx), ((int)now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 77: // STATE 6 - pending_state.pml:94 - [((account_id>=7))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][6] = 1;
		if (!((((int)((P2 *)_this)->account_id)>=7)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 78: // STATE 7 - pending_state.pml:95 - [transactions[tx].reason = INVALID_ACCOUNT] (0:0:1 - 1)
		IfNotBlocked
		reached[2][7] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].reason = 20;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].reason", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 79: // STATE 9 - pending_state.pml:97 - [printf('[TX %d] owner=%e balance=%d reserved=%d ATM_cash=%d ATM_reserved=%d\\n',tx,accounts[account_id].owner,accounts[account_id].balance,accounts[account_id].reserved,atm_cash[atm_id],reserved_cash[atm_id])] (0:0:0 - 1)
		IfNotBlocked
		reached[2][9] = 1;
		Printf("[TX %d] owner=%e balance=%d reserved=%d ATM_cash=%d ATM_reserved=%d\n", ((int)((P2 *)_this)->tx), now.accounts[ Index(((int)((P2 *)_this)->account_id), 7) ].owner, now.accounts[ Index(((int)((P2 *)_this)->account_id), 7) ].balance, now.accounts[ Index(((int)((P2 *)_this)->account_id), 7) ].reserved, now.atm_cash[ Index(((int)((P2 *)_this)->atm_id), 2) ], now.reserved_cash[ Index(((int)((P2 *)_this)->atm_id), 2) ]);
		_m = 3; goto P999; /* 0 */
	case 80: // STATE 10 - pending_state.pml:103 - [((amount<=0))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][10] = 1;
		if (!((((P2 *)_this)->amount<=0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 81: // STATE 11 - pending_state.pml:104 - [transactions[tx].reason = INVALID_AMOUNT] (0:0:1 - 1)
		IfNotBlocked
		reached[2][11] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].reason = 19;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].reason", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 82: // STATE 12 - pending_state.pml:105 - [((amount>1000))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][12] = 1;
		if (!((((P2 *)_this)->amount>1000)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 83: // STATE 13 - pending_state.pml:106 - [transactions[tx].reason = LIMIT_EXCEEDED] (0:0:1 - 1)
		IfNotBlocked
		reached[2][13] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].reason = 18;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].reason", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 84: // STATE 15 - pending_state.pml:109 - [((amount>(accounts[account_id].balance-accounts[account_id].reserved)))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][15] = 1;
		if (!((((P2 *)_this)->amount>(now.accounts[ Index(((int)((P2 *)_this)->account_id), 7) ].balance-now.accounts[ Index(((int)((P2 *)_this)->account_id), 7) ].reserved))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 85: // STATE 16 - pending_state.pml:110 - [transactions[tx].reason = INSUFFICIENT_FUNDS] (0:0:1 - 1)
		IfNotBlocked
		reached[2][16] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].reason = 17;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].reason", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 86: // STATE 18 - pending_state.pml:113 - [((amount>(atm_cash[atm_id]-reserved_cash[atm_id])))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][18] = 1;
		if (!((((P2 *)_this)->amount>(now.atm_cash[ Index(((int)((P2 *)_this)->atm_id), 2) ]-now.reserved_cash[ Index(((int)((P2 *)_this)->atm_id), 2) ]))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 87: // STATE 19 - pending_state.pml:114 - [transactions[tx].reason = INSUFFICIENT_CASH] (0:0:1 - 1)
		IfNotBlocked
		reached[2][19] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].reason = 16;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].reason", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 88: // STATE 21 - pending_state.pml:116 - [transactions[tx].reason = VALIDATED] (0:0:1 - 1)
		IfNotBlocked
		reached[2][21] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].reason = 21;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].reason", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 89: // STATE 30 - pending_state.pml:123 - [((transactions[tx].reason==VALIDATED))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][30] = 1;
		if (!((now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason==21)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 90: // STATE 31 - pending_state.pml:124 - [assert(((amount>0)&&(amount<=1000)))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][31] = 1;
		spin_assert(((((P2 *)_this)->amount>0)&&(((P2 *)_this)->amount<=1000)), "((amount>0)&&(amount<=1000))", II, tt, t);
		_m = 3; goto P999; /* 0 */
	case 91: // STATE 32 - pending_state.pml:130 - [pending_request!tx,account_id,atm_id,amount] (0:0:0 - 1)
		IfNotBlocked
		reached[2][32] = 1;
		if (q_full(now.pending_request))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.pending_request);
		sprintf(simtmp, "%d", ((int)((P2 *)_this)->tx)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P2 *)_this)->account_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P2 *)_this)->atm_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((P2 *)_this)->amount); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.pending_request, 0, ((int)((P2 *)_this)->tx), ((int)((P2 *)_this)->account_id), ((int)((P2 *)_this)->atm_id), ((P2 *)_this)->amount, 4);
		if (q_zero(now.pending_request)) { boq = now.pending_request; };
		_m = 2; goto P999; /* 0 */
	case 92: // STATE 33 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[2][33] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P2 *)_this)->tx), ((int)now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 93: // STATE 35 - pending_state.pml:132 - [printf('[TX %d] Queued for reservation; balance and cash unchanged\\n',tx)] (0:0:0 - 1)
		IfNotBlocked
		reached[2][35] = 1;
		Printf("[TX %d] Queued for reservation; balance and cash unchanged\n", ((int)((P2 *)_this)->tx));
		_m = 3; goto P999; /* 0 */
	case 94: // STATE 37 - pending_state.pml:134 - [transactions[tx].status = REJECTED] (0:0:1 - 1)
		IfNotBlocked
		reached[2][37] = 1;
		(trpt+1)->bup.oval = now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P2 *)_this)->tx, 7) ].status = 12;
#ifdef VAR_RANGES
		logval("transactions[Account_validation:tx].status", now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].status);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 95: // STATE 38 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[2][38] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P2 *)_this)->tx), ((int)now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P2 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 96: // STATE 42 - pending_state.pml:137 - [checked_count = (checked_count+1)] (0:0:1 - 3)
		IfNotBlocked
		reached[2][42] = 1;
		(trpt+1)->bup.oval = ((int)now.checked_count);
		now.checked_count = (((int)now.checked_count)+1);
#ifdef VAR_RANGES
		logval("checked_count", ((int)now.checked_count));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 97: // STATE 46 - pending_state.pml:139 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[2][46] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC ATM */
	case 98: // STATE 1 - pending_state.pml:75 - [atm_request[id]?tx,account_id,atm_id,amount] (0:0:4 - 1)
		reached[1][1] = 1;
		if (q_zero(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ]))
		{	if (boq != now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ]) continue;
		} else
		{	if (boq != -1) continue;
		}
		if (q_len(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ]) == 0) continue;

		XX=1;
		(trpt+1)->bup.ovals = grab_ints(4);
		(trpt+1)->bup.ovals[0] = ((int)((P1 *)_this)->tx);
		(trpt+1)->bup.ovals[1] = ((int)((P1 *)_this)->account_id);
		(trpt+1)->bup.ovals[2] = ((int)((P1 *)_this)->atm_id);
		(trpt+1)->bup.ovals[3] = ((P1 *)_this)->amount;
		;
		((P1 *)_this)->tx = qrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 0, 0);
#ifdef VAR_RANGES
		logval("ATM:tx", ((int)((P1 *)_this)->tx));
#endif
		;
		((P1 *)_this)->account_id = qrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 1, 0);
#ifdef VAR_RANGES
		logval("ATM:account_id", ((int)((P1 *)_this)->account_id));
#endif
		;
		((P1 *)_this)->atm_id = qrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 2, 0);
#ifdef VAR_RANGES
		logval("ATM:atm_id", ((int)((P1 *)_this)->atm_id));
#endif
		;
		((P1 *)_this)->amount = qrecv(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ], XX-1, 3, 1);
#ifdef VAR_RANGES
		logval("ATM:amount", ((P1 *)_this)->amount);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ]);
			sprintf(simtmp, "%d", ((int)((P1 *)_this)->tx)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P1 *)_this)->account_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((int)((P1 *)_this)->atm_id)); strcat(simvals, simtmp);
			strcat(simvals, ",");
			sprintf(simtmp, "%d", ((P1 *)_this)->amount); strcat(simvals, simtmp);
		}
#endif
		if (q_zero(now.atm_request[ Index(((int)((P1 *)_this)->id), 2) ]))
		{	boq = -1;
#ifndef NOFAIR
			if (fairness
			&& !(trpt->o_pm&32)
			&& (now._a_t&2)
			&&  now._cnt[now._a_t&1] == II+2)
			{	now._cnt[now._a_t&1] -= 1;
#ifdef VERI
				if (II == 1)
					now._cnt[now._a_t&1] = 1;
#endif
#ifdef DEBUG
			printf("%3ld: proc %d fairness ", depth, II);
			printf("Rule 2: --cnt to %d (%d)\n",
				now._cnt[now._a_t&1], now._a_t);
#endif
				trpt->o_pm |= (32|64);
			}
#endif

		};
		_m = 4; goto P999; /* 0 */
	case 99: // STATE 2 - pending_state.pml:76 - [printf('[TX %d] ATM %d received request; forwarding to bank\\n',tx,id)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][2] = 1;
		Printf("[TX %d] ATM %d received request; forwarding to bank\n", ((int)((P1 *)_this)->tx), ((int)((P1 *)_this)->id));
		_m = 3; goto P999; /* 0 */
	case 100: // STATE 3 - pending_state.pml:77 - [bank_request!tx,account_id,atm_id,amount] (0:0:0 - 1)
		IfNotBlocked
		reached[1][3] = 1;
		if (q_full(now.bank_request))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.bank_request);
		sprintf(simtmp, "%d", ((int)((P1 *)_this)->tx)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P1 *)_this)->account_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P1 *)_this)->atm_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((P1 *)_this)->amount); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.bank_request, 0, ((int)((P1 *)_this)->tx), ((int)((P1 *)_this)->account_id), ((int)((P1 *)_this)->atm_id), ((P1 *)_this)->amount, 4);
		if (q_zero(now.bank_request)) { boq = now.bank_request; };
		_m = 2; goto P999; /* 0 */
	case 101: // STATE 7 - pending_state.pml:79 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[1][7] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Withdraw_request */
	case 102: // STATE 1 - pending_state.pml:57 - [assert((tx<7))] (0:9:5 - 1)
		IfNotBlocked
		reached[0][1] = 1;
		spin_assert((((int)((P0 *)_this)->tx)<7), "(tx<7)", II, tt, t);
		/* merge: assert((atm_id<2))(9, 2, 9) */
		reached[0][2] = 1;
		spin_assert((((int)((P0 *)_this)->atm_id)<2), "(atm_id<2)", II, tt, t);
		/* merge: transactions[tx].account_id = account_id(9, 3, 9) */
		reached[0][3] = 1;
		(trpt+1)->bup.ovals = grab_ints(5);
		(trpt+1)->bup.ovals[0] = ((int)now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].account_id);
		now.transactions[ Index(((P0 *)_this)->tx, 7) ].account_id = ((int)((P0 *)_this)->account_id);
#ifdef VAR_RANGES
		logval("transactions[Withdraw_request:tx].account_id", ((int)now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].account_id));
#endif
		;
		/* merge: transactions[tx].atm_id = atm_id(9, 4, 9) */
		reached[0][4] = 1;
		(trpt+1)->bup.ovals[1] = ((int)now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].atm_id);
		now.transactions[ Index(((P0 *)_this)->tx, 7) ].atm_id = ((int)((P0 *)_this)->atm_id);
#ifdef VAR_RANGES
		logval("transactions[Withdraw_request:tx].atm_id", ((int)now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].atm_id));
#endif
		;
		/* merge: transactions[tx].amount = amount(9, 5, 9) */
		reached[0][5] = 1;
		(trpt+1)->bup.ovals[2] = now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].amount;
		now.transactions[ Index(((P0 *)_this)->tx, 7) ].amount = ((P0 *)_this)->amount;
#ifdef VAR_RANGES
		logval("transactions[Withdraw_request:tx].amount", now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].amount);
#endif
		;
		/* merge: transactions[tx].status = NEWREQ(9, 6, 9) */
		reached[0][6] = 1;
		(trpt+1)->bup.ovals[3] = now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].status;
		now.transactions[ Index(((P0 *)_this)->tx, 7) ].status = 15;
#ifdef VAR_RANGES
		logval("transactions[Withdraw_request:tx].status", now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].status);
#endif
		;
		/* merge: transactions[tx].reason = NONE(9, 7, 9) */
		reached[0][7] = 1;
		(trpt+1)->bup.ovals[4] = now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].reason;
		now.transactions[ Index(((P0 *)_this)->tx, 7) ].reason = 22;
#ifdef VAR_RANGES
		logval("transactions[Withdraw_request:tx].reason", now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].reason);
#endif
		;
		_m = 3; goto P999; /* 6 */
	case 103: // STATE 8 - pending_state.pml:48 - [printf('[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\\n',tx,transactions[tx].account_id,transactions[tx].atm_id,transactions[tx].amount,transactions[tx].status,transactions[tx].reason)] (0:0:0 - 1)
		IfNotBlocked
		reached[0][8] = 1;
		Printf("[TX %d] account=%d ATM=%d amount=%d state=%e reason=%e\n", ((int)((P0 *)_this)->tx), ((int)now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].account_id), ((int)now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].atm_id), now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].amount, now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].status, now.transactions[ Index(((int)((P0 *)_this)->tx), 7) ].reason);
		_m = 3; goto P999; /* 0 */
	case 104: // STATE 11 - pending_state.pml:66 - [atm_request[atm_id]!tx,account_id,atm_id,amount] (0:0:0 - 1)
		IfNotBlocked
		reached[0][11] = 1;
		if (q_full(now.atm_request[ Index(((int)((P0 *)_this)->atm_id), 2) ]))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.atm_request[ Index(((int)((P0 *)_this)->atm_id), 2) ]);
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->tx)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->account_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((int)((P0 *)_this)->atm_id)); strcat(simvals, simtmp);		strcat(simvals, ",");
		sprintf(simtmp, "%d", ((P0 *)_this)->amount); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.atm_request[ Index(((int)((P0 *)_this)->atm_id), 2) ], 0, ((int)((P0 *)_this)->tx), ((int)((P0 *)_this)->account_id), ((int)((P0 *)_this)->atm_id), ((P0 *)_this)->amount, 4);
		if (q_zero(now.atm_request[ Index(((int)((P0 *)_this)->atm_id), 2) ])) { boq = now.atm_request[ Index(((int)((P0 *)_this)->atm_id), 2) ]; };
		_m = 2; goto P999; /* 0 */
	case 105: // STATE 12 - pending_state.pml:67 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[0][12] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */
	case  _T5:	/* np_ */
		if (!((!(trpt->o_pm&4) && !(trpt->tau&128))))
			continue;
		/* else fall through */
	case  _T2:	/* true */
		_m = 3; goto P999;
#undef rand
	}

