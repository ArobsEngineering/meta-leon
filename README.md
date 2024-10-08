# meta-leon
Yocto meta layer with Gaisler LEON SoC support.

This project is developed by Arobs in accordance with the terms of
ESA Contract No. 4000141876/23/NL/GLC/adu.

# Supported SoC
- GR740 (LEON4)
- GR765 (LEON5)

# Build instructions
- Follow the Yocto instructions about how to prepare the build machine:
  https://docs.yoctoproject.org/brief-yoctoprojectqs/index.html#build-host-packages
- Clone the `poky` official GIT repo and switch to branch `kirkstone`
  ```bash
  git clone https://git.yoctoproject.org/git/poky
  git checkout kirkstone
  ```
- Clone/Copy the `meta-leon` directory inside `poky` clone folder
- Set the bitbake build environment
  ```bash
  source oe-init-build-env build_gr740
  ```
- Select the GR740 target machine by adding this entry `MACHINE = gr740` into your configuration file `conf/local.conf`
  ```bash
  $ cat ./conf/local.conf
    #
    # Machine Selection
    #
    # You need to select a specific machine to target the build with. There are a selection
    # of emulated machines available which can boot and run in the QEMU emulator:
    #
    MACHINE = "gr740"
  ```
  ***Use `MACHINE = gr765` for GR765 build***

- Append the `meta-leon` layer path to the `BBLAYERS` into your configuration file `conf/bblayers.conf`:
  ```console
  $ cat conf/bblayers.conf
    # POKY_BBLAYERS_CONF_VERSION is increased each time build/conf/bblayers.conf
    # changes incompatibly
    POKY_BBLAYERS_CONF_VERSION = "2"

    BBPATH = "${TOPDIR}"
    BBFILES ?= ""

    BBLAYERS ?= " \
    <your_working_folder>/poky/meta \
    <your_working_folder>/poky/meta-poky \
    <your_working_folder>/poky/meta-yocto-bsp \
    <your_working_folder>/poky/meta-leon \
    "
  ```
  ***Replace `<your_working_folder>` with your real path of `poky` parent folder***
- Build the Leon core image
  ```console
  bitbake leon-core-image
  ```

# Build (standalone rootfs)
- By default the RAM bootable image created includes the bootloader and the Linux image only.
- The Linux kernel is configured to mount the rootfs using NFS.
- The default configuration is: `console=ttyS0,38400 root=/dev/nfs nfsroot=192.168.0.1:/home/exports/nfsroot,nolock,tcp,vers=3 ip=192.168.0.31:192.168.0.1::255.255.255.0:leon:eth0:none:192.168.0.1`.
  The server IP is `192.168.0.1` and the rootfs archive shall be extracted to `/home/exports/nfsroot` folder that has to be exported by NFS.
  The NFS folder name and server IP address can be customized by setting the variable `GAISLER_MKIMAGE_NFS_CMDLINE` with the new value into your configuration file `conf\local.conf`
- These are the main build artefacts (see folder `poky/build_gr740/tmp/deploy/images/gr740`):
  - `vmlinux-${MACHINE}.bin`: Linux ELF image including debug symbols
  - `leon-core-image-${MACHINE}.tar.gz`: archive containing the rootfs
  - `leon-core-image-${MACHINE}.ram`: Bootable Linux RAM image expecting mounting rootfs over NFS

# Build (initramfs)
- Add the variable `INITRAMFS_IMAGE_BUNDLE = "1"` into your `conf/local.conf`
- The RAM bootable image created will contain the the bootloader, Linux image and the rootfs
- The `initramfs` rootfs is not a minimal rootfs.
  This is the same with standalone rootfs that increases significantly the Linux and RAM images size
- These are the main build artefacts (see folder `poky/build_gr740/tmp/deploy/images/gr740`):
  - `vmlinux-initramfs-${MACHINE}.bin`: Linux ELF image including debug symbols
  - `leon-core-image-initramfs-${MACHINE}.ram`: Bootable Linux RAM image including the rootfs

# Deploy
- Default Linux Yocto user is `root` and no password
- The deployment is specific to the target, connection or image used
- Use `grmon` version with support for your hardware

## `initramfs` RAM image
### GR740 with grmon-pro-3.3.9 over Ethernet debug link
```console
$ grmon -eth 192.168.0.30 -nosram -nb -u
grmon3> load leon-core-image-initramfs-gr740.ram
grmon3> symbols vmlinux-initramfs-gr740.bin
grmon3> run
Poky (Yocto Project Reference Distro) 4.0.20 gr740 /dev/ttyS0

gr740 login: root
root@gr740:~#
```
### GR740 with grmon-pro-3.3.9 over FTDI debug link
***This might be very slowly due to big file sizes and slow connection***
```console
$ grmon -ftdi -nosram -nb -u
grmon3> load leon-core-image-initramfs-gr740.ram
grmon3> symbols vmlinux-initramfs-gr740.bin
grmon3> run
Poky (Yocto Project Reference Distro) 4.0.20 gr740 /dev/ttyS0

gr740 login: root
root@gr740:~#
```
### `tsim-leon4-3.1.10`
```console
$ tsim-leon4 leon-core-image-initramfs-gr740.ram
tsim> load leon-core-image-initramfs-gr740.ram
tsim> symbols vmlinux-initramfs-gr740.bin
tsim> run
Poky (Yocto Project Reference Distro) 4.0.20 gr740 /dev/ttyS0

gr740 login: root
root@gr740:~#
```

## Standalone rootfs with NFS
### GR740 with grmon-pro-3.3.9 over Ethernet debug link
***The exported NFS folder and server IP address should be set at build time - see Build (standalone rootfs)***
- Extract the rootfs archive to your disk and set the owner to `root`:
```console
$ cd <your_nfs_folder_to_export>
$ tar -zxf `leon-core-image-${MACHINE}.tar.gz`
$ sudo chown -R root:root ./
```
- Export the <your_nfs_folder_to_export> folder using NFS server:
  https://www.digitalocean.com/community/tutorials/how-to-set-up-an-nfs-mount-on-ubuntu-20-04
- Boot the image:
```console
$ grmon -eth 192.168.0.30 -nosram -nb -u
grmon3> load leon-core-image-gr740.ram
grmon3> symbols vmlinux-gr740.bin
grmon3> run
Poky (Yocto Project Reference Distro) 4.0.20 gr740 /dev/ttyS0

gr740 login: root
root@gr740:~#
```

# `perf` with `SafeSU` support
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

## `perf` example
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
### `perf` debug
 - Enable SafeSU kernel driver printing to kernel log:
```console
root@gr765:~# echo -n 'file drivers/perf/safesu_pmu.c +p' > /sys/kernel/debug/dynamic_debug/control
```

### `perf` known limitations
- `perf record` is not supported due to missing sampling/interrupt driver support
- `perf per-process mode` is not supported and the core(s) shall be set with option `-C`
```console
# Example with multiple cores selection
root@gr740:~# perf stat -e SafeSU/store/ -C 0,1 sleep .1
```

# Known Limitations
- Tested with poky `kirkstone` branch only
- Minimal tested on HW boards (GR740, GR765) and simulator (tsim4)
- Build verified on Ubuntu 20.04 only
- No `L5STAT` Linux driver support
- No `libseccomp` support for SPARC architecture
- Added (not tested) LEON `liburcu` support