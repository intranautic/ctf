#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public

nm -C --defined-only /tmp/orig/server_orig 2>/dev/null | awk '$2 ~ /[TtWw]/ {print $3}' | sort > /tmp/orig_funcs.txt
nm -C --defined-only bin/server | awk '$2 ~ /[TtWw]/ {print $3}' | sort > /tmp/new_funcs.txt

echo '--- only in original ---'
comm -23 /tmp/orig_funcs.txt /tmp/new_funcs.txt
echo '--- only in rebuild ---'
comm -13 /tmp/orig_funcs.txt /tmp/new_funcs.txt
echo '--- common count ---'
comm -12 /tmp/orig_funcs.txt /tmp/new_funcs.txt | wc -l
echo '--- original function count ---'
wc -l < /tmp/orig_funcs.txt
