Deploy
------

- Default Linux Yocto user is `root` and no password
- The deployment is specific to the target, connection or image used
- Use `grmon` version with support for your hardware

`initramfs` RAM image
---------------------

GR740 with grmon-pro-3.3.9 over Ethernet debug link
---------------------------------------------------

```console
$ grmon -eth 192.168.0.30 -nosram -nb -u
grmon3> load leon-core-image-initramfs-gr740.ram
grmon3> symbols vmlinux-initramfs-gr740.bin
grmon3> run
Poky (Yocto Project Reference Distro) 4.0.20 gr740 /dev/ttyS0

gr740 login: root
root@gr740:~#
```
GR740 with grmon-pro-3.3.9 over FTDI debug link
-----------------------------------------------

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
`tsim-leon4-3.1.10`
-------------------

```console
$ tsim-leon4 leon-core-image-initramfs-gr740.ram
tsim> load leon-core-image-initramfs-gr740.ram
tsim> symbols vmlinux-initramfs-gr740.bin
tsim> run
Poky (Yocto Project Reference Distro) 4.0.20 gr740 /dev/ttyS0

gr740 login: root
root@gr740:~#
```

Standalone rootfs with NFS
--------------------------

GR740 with grmon-pro-3.3.9 over Ethernet debug link
---------------------------------------------------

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