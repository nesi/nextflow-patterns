# simple workflow

![alt text](assets/simple_workflow.png)

## Running

In an interactive session with the Nextflow module loaded: `nextflow run simple`.

To submit as a scheduled Slurm job, update the account/path details in [simple.sh](simple.sh) and then: `sbatch simple.sh`.

## Input parameters:

- `--lat_path`: path to the file with the latitudes, default: `assets/lat.txt`
- `--lon_path`: path to the file with the longitudes, default: `assets/lon.txt`
- `--seed_path`: path to the file with the random seeds, default: `assets/seed.txt`
- `--max_models`: maximum number of models to run, default: 10

These default parameters are set in [nextflow.config](nextflow.config).
