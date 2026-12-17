#!/bin/bash
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: © 2026 m-creations GmbH
# prepare-source.sh OUT
# Fetches h2o at the commit named in COMMIT, adds debian/ and stamps the
# snapshot version 2.3.0~dev+<commit date>.g<short sha>-0mc1. OUT is then
# a source tree that dpkg-buildpackage -b builds.
set -euo pipefail

here=$(dirname "$(readlink -f "$0")")/..
out=${1:?output directory}
commit=$(cat "$here/COMMIT")

rm -rf "$out"
git init -q "$out"
git -C "$out" fetch -q --depth 1 https://github.com/h2o/h2o.git "$commit"
git -C "$out" checkout -q FETCH_HEAD
date=$(git -C "$out" log -1 --format=%cd --date=format:%Y%m%d)
version="2.3.0~dev+${date}.g${commit:0:7}"
# git metadata stays out; the submodules are not needed for the build
rm -rf "$out/.git" "$out/.gitmodules"

cp -a "$here/debian" "$out/"
( cd "$out" \
  && DEBEMAIL=${DEBEMAIL:-information@m-creations.com} \
     DEBFULLNAME=${DEBFULLNAME:-m-creations GmbH} \
     dch -b -v "${version}-0mc1" --distribution UNRELEASED \
       --force-distribution "Snapshot of upstream commit ${commit:0:7}." )
echo "$version"
