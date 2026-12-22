/* Local-run stub: binary needs libcrypto.so.1.0.0 (OPENSSL_1.0.0) only for
   MD5_Init/Update/Final in get_server_key(), which the exploit never calls. */
int MD5_Init(void *c) { (void)c; return 1; }
int MD5_Update(void *c, const void *d, unsigned long n) { (void)c; (void)d; (void)n; return 1; }
int MD5_Final(unsigned char *o, void *c) { (void)o; (void)c; return 1; }
