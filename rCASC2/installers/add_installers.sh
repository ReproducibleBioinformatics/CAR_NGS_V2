#!/usr/bin/env bash
# Adds the third-party installers needed by the rCASC2 images, split in parts under 100 MB (GitHub file limit).
# GitHub Actions reassembles them and builds the images (.github/workflows/rcasc2-docker.yml).
#   ./add_installers.sh /path/cellranger-10.1.0.tar.gz /path/bcl2fastq2-v2.20.0.422-Linux-x86_64.rpm
# By adding them you confirm that you accepted the 10x Genomics and Illumina licences (see rCASC2/LICENSES.md).
set -euo pipefail
cd "$(dirname "$0")"
add() { local src=$1 name=$2; rm -f "$name".part*; split -b 95m -d -a 3 "$src" "$name.part"; ls "$name".part* | wc -l | xargs echo "$name: parts"; }
add "${1:?cellranger tarball}" cellranger-10.1.0.tar
add "${2:?bcl2fastq rpm}" bcl2fastq2-v2.20.0.422-Linux-x86_64.rpm
sha256sum "$1" "$2" | sed 's|  .*/|  |' > SHA256SUMS
echo "now: git add rCASC2/installers && git commit && git push"
