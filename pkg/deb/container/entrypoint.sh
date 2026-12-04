#!/bin/bash

set -xe

# Build the Debian package from either a local checkout (SOURCE_DIR) or a
# clone of REPO_URL at REPO_REF. The CI workflow mounts the exact checkout so
# no branch has to exist in another repository.
ref=${REPO_REF:-${1:-main}}
repo_url=${REPO_URL:-https://github.com/Achiefs/AutomatedFim.git}
source_dir=${SOURCE_DIR:-}

if [ -n "${source_dir}" ]; then
    repo_dir="${source_dir}"
else
    repo_dir=/tmp/repo
    git clone "${repo_url}" "${repo_dir}"
    git -C "${repo_dir}" checkout "${ref}"
fi

cd "${repo_dir}/pkg/deb"
./builder.sh
cp fim_*.deb /tmp/output/
chown 1000:1000 /tmp/output/fim_*.deb
