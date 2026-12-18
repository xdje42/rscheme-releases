#!/bin/sh
# Run from this directory to build the release.
# Args: host prefix
# host is one of i386-linux, amd64-linux, aarch64-linux, aarch64-darwin

if [ $# -ne 2 ]
then
  echo >&2 "Usage: build-release.sh host prefix"
  exit 1
fi

set -eu
set -x

HOST=$1
PREFIX=$2

cd rs-0.7.3.4-b7

case $HOST in
i386-linux)
  make -w stage1 CONFIG_OPTS="--host=i386-linux" CC="gcc -m32" LD="ld -m elf_i386"
  cd src
  CC="gcc -m32" ./configure --host=i386-linux --prefix=$PREFIX
  make -w all CC="gcc -m32" LD="ld -m elf_i386"
  make -w rsc CC="gcc -m32" LD="ld -m elf_i386"
  ;;
amd64-linux | aarch64-linux | aarch64-darwin)
  make -w stage1
  cd src
  ./configure --prefix=$PREFIX
  make -w all
  make -w rsc
  ;;
*)
  echo >&2 "Invalid host: $HOST"
  exit 1
  ;;
esac
