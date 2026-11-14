# Native gdb session on the target:  gdb -batch -x /usr/share/gdbtest/session_native.gdb /usr/bin/gdbtest
set pagination off
set confirm off
set width 0
directory /usr/share/gdbtest
break level5
run
source /usr/share/gdbtest/session_body.gdb
