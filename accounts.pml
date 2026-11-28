/* Account IDs are the array indices 0..6. All amounts are in USD. */
#define ACCOUNT_COUNT 7
#define BACH 0
#define KHANH 1
#define VU 2
#define NGUYEN 3
#define HIEU 4
#define PHAT 5
#define KHOA 6

mtype = { Bach, Khanh, Vu, Nguyen, Hieu, Phat, Khoa };

typedef Account {
    mtype owner;
    int balance;
    int reserved;
}

Account accounts[ACCOUNT_COUNT];

/* Called once by init. These variables reset on every new SPIN run.
 * Later reserve/commit processes can update reserved and balance.
 */
inline init_accounts() {
    accounts[BACH].owner = Bach;
    accounts[BACH].balance = 1200;
    accounts[KHANH].owner = Khanh;
    accounts[KHANH].balance = 800;
    accounts[VU].owner = Vu;
    accounts[VU].balance = 500;
    accounts[NGUYEN].owner = Nguyen;
    accounts[NGUYEN].balance = 2000;
    accounts[HIEU].owner = Hieu;
    accounts[HIEU].balance = 300;
    accounts[PHAT].owner = Phat;
    accounts[PHAT].balance = 1500;
    accounts[KHOA].owner = Khoa;
    accounts[KHOA].balance = 1000;
    /* All reserved fields start at zero, the Promela default. */
}
