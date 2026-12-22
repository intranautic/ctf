set pagination off
set confirm off
set startup-with-shell off
set environment LD_LIBRARY_PATH=/home/folly/ctf/pwnable.tw/bash_revenge/public/chroot/lib/x86_64-linux-gnu
file /home/folly/ctf/pwnable.tw/bash_revenge/work/bash_dbg
break internal_malloc if ((($rdi + 19) & ~7) > 32) && ((($rdi + 19) & ~7) <= 64)
commands
silent
printf "MALLOC %ld\n", $rdi
bt 4
continue
end
break internal_free
commands
silent
printf "FREE %p\n", $rdi
bt 4
continue
end
run --noprofile --norc -i
