#!/bin/sh

DEST=../../build/libandroid-spawn
cd "$(dirname "$0")"
mkdir -p "$DEST"

$CXX $CFLAGS $CPPFLAGS -c posix_spawn.cpp
$AR rcu libandroid-spawn.a posix_spawn.o

install -Dm600 posix_spawn.h "$DEST"/spawn.h
install -Dm600 libandroid-spawn.a "$DEST"/libandroid-spawn.a
