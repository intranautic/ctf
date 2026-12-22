#!/bin/bash
cd /home/folly/ctf/flag4j/gVAULT/src
rm -f users.db
exec python3 vault_server.py
