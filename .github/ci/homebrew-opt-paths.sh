#!/bin/sh
# Replaces the versioned Cellar paths of Homebrew formulae in the libtool
# files of an installation with Homebrew's version-independent opt links.
#
# usage: homebrew-opt-paths.sh PREFIX
#
# Homebrew's .pc files name the versioned Cellar directories of their
# formulae, and libtool copies these paths into the installed .la files.
# A project that builds against the installation later can run on a
# runner with newer formulae, where these directories no longer exist.
set -eu

cellar=$(brew --cellar)
opt=$(brew --prefix)/opt
CELLAR=$cellar OPT=$opt find "$1" -name '*.la' -exec perl -pi -e \
  's{\Q$ENV{CELLAR}\E/([^/\s\x27"]+)/[^/\s\x27"]+/}{$ENV{OPT}/$1/}g' {} +
