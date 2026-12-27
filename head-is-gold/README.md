# head-is-gold

The `master` of txaio, autobahn, zlmdb, xbr, cfxdb and crossbar as one reproducible environment,
for development and testing between releases. To use the packages, install the releases from PyPI.

[`uv.lock`](uv.lock) records the exact commit of each of the six, and the version and hashes of all
other dependencies. It does not change when a `master` moves on, only when it is updated here. The
Git history shows which combination was current at which time.

## Install

Needs [uv](https://docs.astral.sh/uv/), CPython 3.12 or later, and a C/C++ compiler and CMake to
build autobahn and zlmdb. In this folder:

```bash
uv sync --locked
.venv/bin/crossbar version
```

With another Python version: `uv sync --locked --python 3.12`.

Run the unit tests of crossbar:

```bash
uv sync --locked --group test
.venv/bin/python -m twisted.trial crossbar
```

PyPy is not supported here, because the `db` extra of crossbar is not available on PyPy.

## Update

From the top-level folder of this repository:

```bash
just head-is-gold-update
```

This moves the six packages to the newest commits of `master` and leaves the other dependencies as
they are, unless a package needs a newer version. Run the tests before committing the new `uv.lock`.

`just head-is-gold-check` checks that `uv.lock` fits `pyproject.toml`, and lists the six commits.
