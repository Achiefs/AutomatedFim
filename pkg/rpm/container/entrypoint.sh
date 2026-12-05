#!/bin/bash

set -xe

ref=${REPO_REF:-${1:-main}}
repo_url=${REPO_URL:-https://github.com/Achiefs/AutomatedFim.git}
source_dir=${SOURCE_DIR:-}

repo_dir=/tmp/repo

if [ -n "${source_dir}" ]; then
    mkdir -p "${repo_dir}"
    cp -a "${source_dir}/." "${repo_dir}/"
else
    git clone "${repo_url}" "${repo_dir}"
    git -C "${repo_dir}" checkout "${ref}"
fi

cd "${repo_dir}/pkg/rpm"
./builder.sh
cp fim-*.rpm /tmp/output/
chown 1000:1000 /tmp/output/fim-*.rpm
