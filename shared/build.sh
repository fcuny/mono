#!/usr/bin/env bash

set -xeuo pipefail

git clone "https://github.com/bootc-dev/bootc.git" .
 
export CARGO_PROFILE_RELEASE_DEBUG=false
make bin install-all DESTDIR=/output

# Measurement for the debug info experiment, not for merging.
git rev-parse HEAD
ls -l /output/usr/bin/bootc /output/usr/bin/system-reinstall-bootc
du -sh /output target target/* /tmp/rust
