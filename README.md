# meta-leon
==================

Yocto meta layer with support for the Gaisler LEON targets.

# Supported targets
- GR740 development board (LEON3)

# Build instructions
- Clone the `poky` official GIT repo and switch to branch `kirkstone`
- Clone/Copy the `meta-leon` directory into `poky` clone folder
- Set the build environment: `source oe-init-build-env build_gr740`
- Set the build target machine `MACHINE = gr740` into configuration file `conf/local.conf`
- Append the `meta-leon` layer path to the `BBLAYERS` into configuration file `conf/bblayers.conf`
- Build the Leon3 core image: `bitbake leon-core-image`

# Deploy instructions

# Known Limitations
- Tested with poky `kirkstone` branch only
- Minimal tested on GR740 board and
