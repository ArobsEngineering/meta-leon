`perf` with `SafeSU` support
----------------------------

- Linux Yocto distribution supports GR765 SafeSU (LEON5 only)
- Hardware reference document: `GR765-UM_satats_MAY24-1.pdf`
- Supported `SafeSU` PMU events can be listed using the `perf list` command:
```console
root@gr740:~# perf list

List of pre-defined events (to be used in -e):
...
  SafeSU/branch-lane0/                               [Kernel PMU event]
  SafeSU/branch-lane1/                               [Kernel PMU event]
  SafeSU/branch-mispredict/                          [Kernel PMU event]
  SafeSU/cycles-branch-mispredict/                   [Kernel PMU event]
  SafeSU/cycles-hold-n/                              [Kernel PMU event]
  SafeSU/cycles-not-debug/                           [Kernel PMU event]
  SafeSU/dbg-high/                                   [Kernel PMU event]
  SafeSU/dbg-low/                                    [Kernel PMU event]
  SafeSU/fpu-oper-lane0/                             [Kernel PMU event]
  SafeSU/fpu-oper-lane1/                             [Kernel PMU event]
  SafeSU/instr-lane0/                                [Kernel PMU event]
  SafeSU/instr-lane1/                                [Kernel PMU event]
  SafeSU/l2s-non-seq-read/                           [Kernel PMU event]
  SafeSU/l2s-non-seq-write/                          [Kernel PMU event]
  SafeSU/l2s-seq-read/                               [Kernel PMU event]
  SafeSU/l2s-seq-write/                              [Kernel PMU event]
  SafeSU/load/                                       [Kernel PMU event]
  SafeSU/migs-non-seq-read/                          [Kernel PMU event]
  SafeSU/migs-non-seq-write/                         [Kernel PMU event]
  SafeSU/migs-seq-read/                              [Kernel PMU event]
  SafeSU/migs-seq-write/                             [Kernel PMU event]
  SafeSU/store/                                      [Kernel PMU event]
...
```
- The SafeSU event(s) can be selected using the `perf -e` option:
```console
# Example with multiple events selection on core 1
root@gr740:~# perf stat -e SafeSU/store/,SafeSU/load/,SafeSU/instr-lane0/ -C 1 sleep .1
```
- `l2s` events requires set of the `stripe` [0-3] and `master` [0-7] values
```console
# Example with L2S event with stripe set to 3 and master to 7
perf stat -e SafeSU/event=l2s-seq-read,stripe=3,master=7/ -C 0 sleep .1
```
- `migs` events requires set of the `stripe` [0-3] value
```console
# Example with MIGS event with stripe set to 0
perf stat -e SafeSU/event=migs-non-seq-write,stripe=0/ -C 0 sleep .1
```

`perf` example
--------------

```console
# Multiple SafeSU events on two GR765 cores
root@gr765:~# perf stat -e SafeSU/store/,SafeSU/branch-lane0/,SafeSU/branch-lane1/,SafeSU/branch-mispredict/,SafeSU/cycles-branch-mispredict/,SafeSU/cycles-hold-n/,SafeSU/cycles-not-debug/,SafeSU/fpu-oper-lane0/,SafeSU/fpu-oper-lane1/,SafeSU/instr-lane0/,SafeSU/instr-lane1/,SafeSU/load/ -C 0,1 sleep 10

 Performance counter stats for 'CPU(s) 0,1':

           3309196      SafeSU/store/
          25187544      SafeSU/branch-lane0/
         400216656      SafeSU/branch-lane1/
           9378103      SafeSU/branch-mispredict/
           9180836      SafeSU/cycles-branch-mispredict/
          17925406      SafeSU/cycles-hold-n/
          16783742      SafeSU/cycles-not-debug/
          11384038      SafeSU/fpu-oper-lane0/
           3078486      SafeSU/fpu-oper-lane1/
           3214801      SafeSU/instr-lane0/
           1416048      SafeSU/instr-lane1/
            415373      SafeSU/load/

      10.180501000 seconds time elapsed

```
`perf` debug
------------

 - Enable SafeSU kernel driver printing to kernel log:
```console
root@gr765:~# echo -n 'file drivers/perf/safesu_pmu.c +p' > /sys/kernel/debug/dynamic_debug/control
```

Known Limitations
-----------------

- `perf record` is not supported due to missing sampling/interrupt driver support
- `perf per-process mode` is not supported and the core(s) shall be set with option `-C`
  ```console
  # Example with multiple cores selection
  root@gr740:~# perf stat -e SafeSU/store/ -C 0,1 sleep .1
  ```
- No `L5STAT` Linux `perf` driver support