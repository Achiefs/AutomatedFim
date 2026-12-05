#!/bin/bash

set -xe

: "${REPO_URL:?REPO_URL is required}"
: "${REPO_REF:?REPO_REF is required}"
: "${SOURCE_DIR:?SOURCE_DIR is required}"

repo_dir=/tmp/repo

echo "Building ${REPO_URL} at ${REPO_REF} from ${SOURCE_DIR}"

mkdir -p "${repo_dir}"
cp -a "${SOURCE_DIR}/." "${repo_dir}/"
chown -R "$(id -u):$(id -g)" "${repo_dir}"
test "$(git -C "${repo_dir}" rev-parse HEAD)" = "${REPO_REF}"

cd "${repo_dir}/pkg/deb"
./builder.sh
cp fim_*.deb /tmp/output/
chown 1000:1000 /tmp/output/fim_*.deb
