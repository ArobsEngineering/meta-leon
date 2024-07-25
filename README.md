# meta-leon
==================
Yocto meta layer with Gaisler LEON SoC support.

# Supported boards
- GR740 development board (LEON4)

# Build instructions
- Follow the Yocto instructions about how to prepare the build machine for building a distribution:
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
- Select the target machine `MACHINE = gr740` into configuration file `conf/local.conf`
- Append the `meta-leon` layer path to the `BBLAYERS` into configuration file `conf/bblayers.conf`
- Build the Leon core image
  ```bash
  bitbake leon-core-image
  ```

# Build (standalone rootfs)
- By default the RAM bootable image created includes the bootloader and the Linux image only.
- The Linux kernel is configured to mount the rootfs using NFS.
- The default configuration is: `console=ttyS0,38400 root=/dev/nfs nfsroot=192.168.0.1:/home/exports/nfsroot,nolock,tcp,vers=3 ip=192.168.0.31:192.168.0.1::255.255.255.0:leon:eth0:none:192.168.0.1`.
  The server IP is `192.168.0.1` and the rootfs archive extracted to `/home/exports/nfsroot` is exported by NFS.
  This can be changed by setting the variable `GAISLER_MKIMAGE_NFS_CMDLINE` with the new value into file `conf\local.conf`
- These are the main build artefacts:
  - `vmlinux-${MACHINE}.bin`: Linux ELF image including debug symbols
  - `leon-core-image-${MACHINE}.tar.gz`: archive containing the rootfs
  - `leon-core-image-${MACHINE}.ram`: Bootable Linux RAM image expecting mounting rootfs over NFS

# Build (initramfs)
- Set this variable `INITRAMFS_IMAGE_BUNDLE = "1"` into the `conf/local.conf`
- The RAM bootable image created will contain the the bootloader, Linux image and the rootfs
- The `initramfs` rootfs is not a minimal rootfs.
  This is the same like standalone rootfs and this increase significantly the RAM image size
- These are the main build artefacts:
  - `vmlinux-initramfs-${MACHINE}.bin`: Linux ELF image including debug symbols
  - `leon-core-image-initramfs-${MACHINE}.ram`: Bootable Linux RAM image including the rootfs

# Deploy
- Default Linux Yocto user is `root` and no password
- The deployment is specific to the target, connection or image used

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
***This is might be very slowly due to high file sizes***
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
- Extract the rootfs archive on the

## Standalone rootfs with NFS

# Known Limitations
- Tested with poky `kirkstone` branch only
- Minimal tested on GR740 board and tsim4
- Build was tested on Ubuntu 20.04 only
