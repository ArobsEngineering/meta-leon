`lttng` support
----------------------------
- Starting with Linux kernel 5.7 the `lttng-modules` requires `CONFIG_KPROBE` (dynamic tracepoints) that is not supported on SPARC32 arch.
- Due to missing `lttng-modules`, the kernel code tracing will not be supported.
- Tracing of the userspace code is be possible due to `lttng-ust` and `lttng-tools`.

`lttng` userspace tracing example
--------------

```console
root@gr740:~# lttng create mysession -o /tmp/
Session mysession created.
Traces will be output to /var/volatile/tmp/
root@gr740:~# lttng enable-event -ua
All ust events are enabled in channel channel0
root@gr740:~# lttng start
Tracing started for session mysession
root@gr740:~# LD_PRELOAD=/usr/lib/liblttng-ust-cyg-profile.so.1.0.0 demo
Hello from thread 0
Hello from thread 1
Hello from thread 2
Hello from thread 3
Hello from thread 4
Starting matrix multiplication...
Starting matrix multiplication...
Starting matrix multiplication...
Starting matrix multiplication...
Starting matrix multiplication...
Matrix multiplication completed.
Matrix multiplication completed.
Matrix multiplication completed.
Matrix multiplication completed.
Matrix multiplication completed.
root@gr740:~# lttng stop
Waiting for data availability
Tracing stopped for session mysession
root@gr740:~# lttng view
Trace directory: /var/volatile/tmp/

[13:28:59.864953500] (+?.?????????) gr740 lttng_ust_statedump:start: { cpu_id = 1 }, { }
[13:28:59.865042500] (+0.000089000) gr740 lttng_ust_statedump:procname: { cpu_id = 1 }, { procname = "demo" }
[13:28:59.999429500] (+0.134387000) gr740 lttng_ust_statedump:bin_info: { cpu_id = 1 }, { baddr = 0x50340000, memsz = 100128, path = "/usr/lib/liburcu.so.8.0.0", is_pic = 1, has_build_id = 1, has_debug_link = 1 }
[13:28:59.999486500] (+0.000057000) gr740 lttng_ust_statedump:build_id: { cpu_id = 1 }, { baddr = 0x50340000, _build_id_length = 20, build_id = [ [0] = 0x66, [1] = 0x2F, [2] = 0x3F, [3] = 0x2C, [4] = 0xBE, [5] = 0xCD, [6] = 0x97, [7] = 0x80, [8] = 0xE9, [9] = 0x6B, [10] = 0x53, [11] = 0xC9, [12] = 0x2B, [13] = 0x66, [14] = 0x76, [15] = 0x6C, [16] = 0xC3, [17] = 0x3B, [18] = 0x61, [19] = 0x3A ] }
...
[13:29:00.015181500] (+0.007694000) gr740 lttng_ust_tracef:event: { cpu_id = 3 }, { _msg_length = 20, msg = "Hello from thread 0\n" }
[13:29:00.015399500] (+0.000218000) gr740 lttng_ust_cyg_profile:func_entry: { cpu_id = 3 }, { addr = 0x500011C4, call_site = 0x501BAA2C }
[13:29:00.015899500] (+0.000500000) gr740 lttng_ust_cyg_profile:func_entry: { cpu_id = 1 }, { addr = 0x50001344, call_site = 0x501BAA2C }
[13:29:00.017450500] (+0.001551000) gr740 lttng_ust_tracef:event: { cpu_id = 2 }, { _msg_length = 20, msg = "Hello from thread 1\n" }
[13:29:00.017651500] (+0.000201000) gr740 lttng_ust_cyg_profile:func_entry: { cpu_id = 2 }, { addr = 0x500011C4, call_site = 0x501BAA2C }
[13:29:00.018817500] (+0.001166000) gr740 lttng_ust_tracef:event: { cpu_id = 1 }, { _msg_length = 20, msg = "Hello from thread 2\n" }
[13:29:00.019012500] (+0.000195000) gr740 lttng_ust_cyg_profile:func_entry: { cpu_id = 1 }, { addr = 0x500011C4, call_site = 0x501BAA2C }
[13:29:00.020130500] (+0.001118000) gr740 lttng_ust_cyg_profile:func_entry: { cpu_id = 0 }, { addr = 0x50001344, call_site = 0x501BAA2C }
[13:29:00.021278500] (+0.001148000) gr740 lttng_ust_tracef:event: { cpu_id = 0 }, { _msg_length = 20, msg = "Hello from thread 3\n" }
[13:29:00.021470500] (+0.000192000) gr740 lttng_ust_cyg_profile:func_entry: { cpu_id = 0 }, { addr = 0x500011C4, call_site = 0x501BAA2C }
[13:29:00.021524500] (+0.000054000) gr740 lttng_ust_cyg_profile:func_entry: { cpu_id = 3 }, { addr = 0x50001344, call_site = 0x501BAA2C }
[13:29:00.025037500] (+0.003513000) gr740 lttng_ust_tracef:event: { cpu_id = 3 }, { _msg_length = 20, msg = "Hello from thread 4\n" }
...
root@gr740:~# lttng destroy
Destroying session mysession..
Session mysession destroyed
```

`lttng` Yocto distro configuration example
--------------

```
IMAGE_INSTALL:append = " lttng-tools lttng-ust"
IMAGE_INSTALL:append = " babeltrace2"
```

`lttng` references
--------------
- [`lttng` documentation](lttng.org/docs/v2.13/)
- [How to profile your application](https://lttng.org/man/3/lttng-ust-cyg-profile/v2.5/)