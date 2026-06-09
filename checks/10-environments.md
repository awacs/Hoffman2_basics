# Check 10 — Environments

**For lesson:** [10-environments.md](../lessons/10-environments.md).
**Time:** 15 min.

## Run

From a login node:

1. Modules:
   ```
   module purge
   module load samtools           # or any module from `module avail`
   samtools --version | head -1
   module unload samtools
   samtools --version             # should fail: command not found
   ```

2. Conda env:
   ```
   module load anaconda3          # name may vary; check `module avail anaconda`
   conda env create -f scripts/conda_env_template.yml -n ancestry-test
   conda activate ancestry-test
   bcftools --version | head -1
   conda deactivate
   conda env remove -n ancestry-test
   ```

## Pass when

- Loading samtools makes `samtools --version` work; unloading it makes the command not found. (You understand `module` is reversible state.)
- The conda env creates, activates, runs bcftools at the pinned version (1.17), deactivates, and removes cleanly.

## Fail modes

- **"module: command not found"** → modules system wasn't initialized for your shell. Run `source /etc/profile.d/modules.sh` first; if that fixes it, add it to your `~/.bashrc`.
- **`conda env create` hangs for >5 minutes** → conda's solver is slow on complex envs. Switch to mamba: `conda install -n base -c conda-forge mamba`, then `mamba env create -f ... -n ancestry-test`.
- **"PackageNotFoundError" for bcftools** → channel order or version pin issue. Confirm the YAML has both `bioconda` and `conda-forge` in `channels`, and try without the version pin first to verify availability.
