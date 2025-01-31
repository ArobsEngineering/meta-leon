meta-leon
=========

Yocto meta layer with Gaisler LEON SoC support.

This project is developed by Arobs in accordance with the terms of ESA Contract No. 4000141876/23/NL/GLC/adu.

Contributing
------------

Please submit any patches against the `meta-leon` layer by using the GitHub pull-request feature.
Fork the repo, make a branch, do the work, rebase from upstream, create the pull request.

Maintainers
-----------

- Lucian Banu <banulucian@gmail.com>

Supported SoC
-------------
- GR740 (LEON4)
- GR765 (LEON5)

HowTo
-----

| Documentation              | Description                                               |
|----------------------------|-----------------------------------------------------------|
| [Build](doc/build.md)      | Build `GR740` / `GR765` Yocto image.
| [Deploy](doc/deploy.md)    | Deploy Yocto images on `GR740` / `GR765` / `TSIM4`.
| [`perf`](doc/perf.md)      | Use `perf` with `SafeSU` support on `GR765` (`LEON5` only).
| [`ftrace`](doc/ftrace.md)  | Use `ftrace`.
| [`lttng`](doc/lttng.md)    | Use `lttng`.

Known Limitations
-----------------
- No `libseccomp` support for `sparc` architecture
- Unverified LEON `liburcu` support
- `lttng-modules` not supported due to missing `kprobe` support on SPARC v8