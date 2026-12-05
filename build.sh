#!/bin/sh

set -e

WORKTREE_PATH=worktrees
MAKE_TARGETS="$2"

if [[ -z "$1" ]]; then
	echo "No worktree name provided!"
	exit 1
fi

WORKTREE="$WORKTREE_PATH/$1"

if [[ ! -d "$WORKTREE" ]]; then
	echo "No worktree '$1' found!"
	exit 1
fi

# Workaround for my system - elfutils doesn't builds with LLVM
CC="$(which gcc)"
CXX="$(which g++)"

cd "$WORKTREE"

CC="$CC" CXX="$CXX" make -j"$(nproc)" $MAKE_TARGETS

