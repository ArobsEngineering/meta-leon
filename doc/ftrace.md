`ftrace` support
----------------------------
- The Linux kernel is patched to support `ftrace` on SPARC32
- Supported `ftrace` tracers can be listed using the following commands:
```console
root@gr765:~# cd /sys/kernel/debug/tracing/
root@gr765:/sys/kernel/debug/tracing# cat available_tracers
wakeup_dl wakeup_rt wakeup function nop
```

`ftrace` example
--------------

```console
root@gr765:/sys/kernel/debug/tracing# echo function > current_tracer
root@gr765:/sys/kernel/debug/tracing# echo 1 > tracing_on
root@gr765:/sys/kernel/debug/tracing# ping 192.168.0.81 -c2
PING 192.168.0.81 (192.168.0.81): 56 data bytes
64 bytes from 192.168.0.81: seq=0 ttl=64 time=23.665 ms
64 bytes from 192.168.0.81: seq=1 ttl=64 time=19.271 ms

--- 192.168.0.81 ping statistics ---
2 packets transmitted, 2 packets received, 0% packet loss
round-trip min/avg/max = 19.271/21.468/23.665 ms
root@gr765:/sys/kernel/debug/tracing# echo 0 > tracing_on
root@gr765:/sys/kernel/debug/tracing# cat trace
# tracer: function
#
# entries-in-buffer/entries-written: 144273/402522   #P:2
#
#                                _-----=> irqs-off
#                               / _----=> need-resched
#                              | / _---=> hardirq/softirq
#                              || / _--=> preempt-depth
#                              ||| /     delay
#           TASK-PID     CPU#  ||||   TIMESTAMP  FUNCTION
#              | |         |   ||||      |         |
              sh-298     [001] ....   935.600000: arch_local_irq_save <-kmem_cache_alloc
              sh-298     [001] d...   935.600000: arch_local_irq_restore <-kmem_cache_alloc
              sh-298     [001] ....   935.600000: down_write <-anon_vma_clone
              sh-298     [001] ....   935.600000: anon_vma_interval_tree_insert <-anon_vma_clone
              sh-298     [001] ....   935.600000: up_write <-anon_vma_clone
              sh-298     [001] ....   935.600000: kmem_cache_alloc <-anon_vma_fork
              sh-298     [001] ....   935.600000: should_failslab <-kmem_cache_alloc
              sh-298     [001] ....   935.600000: arch_local_irq_save <-kmem_cache_alloc
              sh-298     [001] d...   935.600000: arch_local_irq_restore <-kmem_cache_alloc
              sh-298     [001] ....   935.600000: kmem_cache_alloc <-anon_vma_fork
              sh-298     [001] ....   935.600000: should_failslab <-kmem_cache_alloc
              sh-298     [001] ....   935.600000: arch_local_irq_save <-kmem_cache_alloc
              sh-298     [001] d...   935.600000: arch_local_irq_restore <-kmem_cache_alloc
              sh-298     [001] ....   935.600000: down_write <-anon_vma_fork
              sh-298     [001] ....   935.600000: anon_vma_interval_tree_insert <-anon_vma_fork
              sh-298     [001] ....   935.600000: up_write <-anon_vma_fork
```

Known Limitations
-----------------
- The `function_graph` tracer is not supported. The kernel patch done enables `STACKTRACE_SUPPORT` for SPARC32 architecture but this is not complete supported.  