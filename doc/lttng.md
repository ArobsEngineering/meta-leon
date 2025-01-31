`lttng` support
----------------------------
- Starting with Linux kernel 5.7 the `lttng-modules` requires `CONFIG_KPROBE` (dynamic tracepoints) that is not supported on SPARC32 arch.
- Due to missing `lttng-modules`, the kernel code tracing will not be supported.
- Tracing of the userspace code should be possible because the `lttng-ust` and `lttng-tools` are buildable (not tested yet).
