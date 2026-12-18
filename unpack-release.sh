#!/bin/sh
# Run from this directory to untar the release and fix problems.

set -eu
set -x

tar xf rs-0.7.3.4-b7.tar.gz

cp config.guess rs-0.7.3.4-b7/handc/config.guess
cp config.guess rs-0.7.3.4-b7/stage0/config.guess
cp config.sub rs-0.7.3.4-b7/handc/config.sub
cp config.sub rs-0.7.3.4-b7/stage0/config.sub

cp mod.c rs-0.7.3.4-b7/handc/cfg/mod.c
cp mod.c rs-0.7.3.4-b7/stage0/cfg/mod.c
