<!--
SPDX-FileCopyrightText: © 2026 m-creations GmbH
SPDX-License-Identifier: MIT
-->

# h2o packaging

Debian and Ubuntu packages of a snapshot of [h2o](https://github.com/h2o/h2o),
built from the packaging that Debian carried until it removed h2o
(upstream stopped tagging releases; it declares its master branch
usable at any time and fixes security flaws there). The packages are
published in the apt repository of m-creations
(https://github.com/m-creations/apt), suites `bookworm`, `trixie`,
`noble` and `resolute`, amd64 and arm64.

`COMMIT` pins the upstream commit; a change of it is a commit of this
repository. `scripts/prepare-source.sh OUT` fetches that commit, adds
`debian/` and stamps the version
`2.3.0~dev+<commit date>.g<short sha>-0mc1`. The workflow builds the
packages on every push and, on a tag, attaches them to the release.

## Packages

- `h2o`: the server, `h2o-httpclient`, `h2olog`, the share files and
  the manual pages.
- `libh2o-evloop-dev`: the static library `libh2o-evloop.a` (evloop
  backend, built position-independent so that it can be linked into
  shared libraries) with its headers and `pkg-config` file.

Upstream builds static libraries only, so the shared-library packages
of the former Debian packaging are gone. The build pins
`WITH_MRUBY=OFF`, `WITH_DTRACE=OFF`, `WITH_IO_URING=OFF`,
`WITH_BROTLI=ON` and `WITH_ZSTD=ON`, and uses the libraries upstream
bundles; the patches of the Debian packaging are not carried (the two
security fixes among them are upstream). The upstream test suite does
not run at build time (it needs a stack of Perl modules and starts
servers); the build checks `h2o --version` and the archive.

## Licence

The packaging is published under the MIT licence; see
`LICENSES/MIT.txt`. h2o and the libraries it bundles carry their own
licences, listed in `debian/copyright`.
