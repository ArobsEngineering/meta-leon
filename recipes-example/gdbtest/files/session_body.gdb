# Shared gdb session body: used unchanged by the native and the gdbserver session.
# --- 1st hit: breakpoint at call depth 5 (worker -> level1 .. level5) ---
info threads
bt
info args
info locals
print *p
# --- C-line steps, stepping into compute() ---
next
step
info args
step
step
info locals
bt
# --- continue: the breakpoint is hit again (iteration 1) ---
continue
bt
# --- go up 2 frames and check the caller's C variables ---
up 2
info args
info locals
print *p
print tag
print ratio
# --- run to the end ---
delete
continue
