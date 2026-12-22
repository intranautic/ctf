#!/bin/bash
cd /home/folly/ctf/intlab/1
export PATH=$HOME/.local/bin:$PATH
python3 -m ROPgadget --binary user_input 2>/dev/null > /tmp/gadgets.txt || ROPgadget --binary user_input > /tmp/gadgets.txt
echo "total gadgets: $(wc -l < /tmp/gadgets.txt)"
echo '--- rsp pivots ---'
grep -E 'rsp' /tmp/gadgets.txt | grep -E 'rdi|leave|pop rsp|xchg' 
echo '--- pop rdi ---'
grep -E 'pop rdi' /tmp/gadgets.txt
echo '--- syscall ---'
grep -E 'syscall' /tmp/gadgets.txt
echo '--- pop rsi/rdx/rax ---'
grep -E 'pop (rsi|rdx|rax)' /tmp/gadgets.txt
echo '--- ret only ---'
head -5 /tmp/gadgets.txt
