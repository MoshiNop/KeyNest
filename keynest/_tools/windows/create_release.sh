#!/bin/bash

set -xeu

TARGET=build/keynest/windows/release/keynest
SOURCE=build/windows/x64/runner/Release


dir="${0%/*}"
basedir="${dir}/../.."

cd "$basedir"

pwd

rm -rf $TARGET
mkdir -p $TARGET

cp -ra $SOURCE/* $TARGET/

# The build puts the Visual C++ runtime next to the app (windows/CMakeLists.txt).
test -f "$TARGET/vcruntime140.dll"

echo "Done."

