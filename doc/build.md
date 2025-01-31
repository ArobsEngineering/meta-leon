Build instructions
------------------

- Follow the Yocto instructions about how to prepare the build machine:
  https://docs.yoctoproject.org/brief-yoctoprojectqs/index.html#build-host-packages
- Clone the `poky` official GIT repo and switch to branch `kirkstone` / tag `kirkstone-4.0.23`
  ```bash
  git clone https://git.yoctoproject.org/git/poky
  git checkout kirkstone
  ```
- Clone/Copy the `meta-leon` directory inside `poky` clone folder
- Set the bitbake build environment
  ```bash
  source oe-init-build-env build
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

Build (standalone rootfs)
-------------------------

- By default the RAM bootable image created includes the bootloader and the Linux image only.
- The Linux kernel is configured to mount the rootfs using NFS.
- The default configuration is: `console=ttyS0,38400 root=/dev/nfs nfsroot=192.168.0.1:/home/exports/nfsroot,nolock,tcp,vers=3 ip=192.168.0.31:192.168.0.1::255.255.255.0:leon:eth0:none:192.168.0.1`.
  The server IP is `192.168.0.1` and the rootfs archive shall be extracted to `/home/exports/nfsroot` folder that has to be exported by NFS.
  The NFS folder name and server IP address can be customized by setting the variable `GAISLER_MKIMAGE_NFS_CMDLINE` with the new value into your configuration file `conf\local.conf`
- These are the main build artefacts (see folder `poky/build/tmp/deploy/images/gr740`):
  - `vmlinux-${MACHINE}.bin`: Linux ELF image including debug symbols
  - `leon-core-image-${MACHINE}.tar.gz`: archive containing the rootfs
  - `leon-core-image-${MACHINE}.ram`: Bootable Linux RAM image expecting mounting rootfs over NFS

Build (initramfs)
-----------------

- Add the variable `INITRAMFS_IMAGE_BUNDLE = "1"` into your `conf/local.conf`
- The RAM bootable image created will contain the the bootloader, Linux image and the rootfs
- The `initramfs` rootfs is not a minimal rootfs.
  This is the same with standalone rootfs that increases significantly the Linux and RAM images size
- These are the main build artefacts (see folder `poky/build/tmp/deploy/images/gr740`):
  - `vmlinux-initramfs-${MACHINE}.bin`: Linux ELF image including debug symbols
  - `leon-core-image-initramfs-${MACHINE}.ram`: Bootable Linux RAM image including the rootfs
