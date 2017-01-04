#!/bin/bash

# Copyright 2017 The Fuchsia Authors
#
# Permission is hereby granted, free of charge, to any person obtaining a
# copy of this software and associated documentation files (the "Software"),
# to deal in the Software without restriction, including without limitation
# the rights to use, copy, modify, merge, publish, distribute, sublicense,
# and/or sell copies of the Software, and to permit persons to whom the
# Software is furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice (including the next
# paragraph) shall be included in all copies or substantial portions of the
# Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
# THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
# FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS
# IN THE SOFTWARE.

if (( $# != 2 ))
  then
    echo "Usage: generate_include_files.sh OUTPUT_DIR CMAKE_PATH"
    exit 1
fi
echo $2
CMAKE_PATH=$2
SOURCE_DIR=$(cd -P -- "$(dirname -- "$0")" && pwd -P)
OUTPUT_DIR=$1

rm -rf $OUTPUT_DIR/cmake_build
mkdir -p $OUTPUT_DIR/cmake_build

cd $OUTPUT_DIR
echo "OUTPUT_DIR $PWD"
$CMAKE_PATH -D CMAKE_BUILD_TYPE=Release $SOURCE_DIR
echo "OK IM ACTUALLY TRYING NOW"

# only make the .inc files
make spirv-tools-build-version
make -f source/CMakeFiles/SPIRV-Tools.dir/build.make source/CMakeFiles/SPIRV-Tools.dir/depend
