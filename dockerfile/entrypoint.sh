#!/bin/bash -e
# A script to build .deb files from a given git directory

if [ $# -ne 3 ]; then
    echo "Invalid argument" >&2
    exit 1
fi

GIT_DIR="$1"
DEB_BRANCH="$2"
OUTDIR="$3"

# Create working directory
TMPDIR=$(mktemp -d)
trap "rm -rf $TMPDIR" EXIT

# Copy the given git directory to the working directory to keep it clean
# (debuild outputs artifacts in the parent and current directories)
cp -r $GIT_DIR $TMPDIR
cd "$TMPDIR/$(basename $GIT_DIR)"

# Copy the packaging branch into the source branch
git checkout $DEB_BRANCH -- debian

# Install dependencies
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get build-dep --no-install-recommends -y .

# Build the package
debuild -us -uc

# Copy package files to the output dir
cp -v ../*.deb $OUTDIR

cd -
