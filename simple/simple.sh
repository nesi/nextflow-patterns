#!/bin/bash -e

#SBATCH --job-name=simple
#SBATCH --time=01:00:00
#SBATCH --ntasks=1
#SBATCH --mem=2GB
#SBATCH --cpus-per-task=1
#SBATCH --account=nesi12345

module load Nextflow/25.10.0

nextflow run simple \
    --outdir ~/00_nesi_projects/nesi12345/nextflow-patterns/simple/out \
    -w /nesi/nobackup/nesi12345/nextflow-patterns/simple/work \
    -with-dag