# Third-party software in the rCASC2 images

The rCASC2 images contain software distributed by third parties under their own licences:

- **Cell Ranger** (cellranger_index, cellranger_count, matrix_reshaper) – 10x Genomics End User Software License Agreement:
  https://www.10xgenomics.com/legal/end-user-software-license-agreement
- **bcl2fastq2** (demultiplexing) – Illumina software licence terms: https://www.illumina.com/company/legal.html

**By pulling or running these images you confirm that you have read and accepted these licences.**
bcl2fastq2 is stored in the repository and Cell Ranger is downloaded at build time from the 10x link, only to let GitHub Actions build the images.
