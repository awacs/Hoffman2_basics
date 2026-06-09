# Lesson 10 — Environment management (modules and conda)

**Goal:** Use `module load` for cluster-provided software and conda for your own dependencies, with pinned versions.
**Prereqs:** Lesson 02.
**Time:** 45 min.

## Why it matters

Reproducibility comes from being explicit about what versions you used. `module load samtools/1.17` is reproducible; bare `samtools` is not. A conda env file pinned to specific versions can be recreated on another cluster (or after Hoffman2 updates its modules). Without this, results next month won't reproduce results today.

## Background

- **Environment Modules** — cluster-provided software (compilers, samtools, bcftools, R, Python, etc.). Commands: `module avail`, `module load`, `module list`, `module unload`, `module purge`.
- **Conda / mamba** — for packages where the cluster's modules don't have what you need or the version you want. Hoffman2 has conda available via a module (`module avail anaconda` to find the current name).

Rule of thumb: prefer `module load` when the cluster has a recent version of what you need; reach for conda when it doesn't or when you need a non-conflicting per-project env.

## Do this

1. **Explore modules:**
   ```
   module avail                 # everything (long output; pipe through less)
   module avail samtools        # filter
   module load samtools/1.17    # load a specific version
   module list                  # what's loaded right now
   samtools --version
   module purge                 # unload everything
   ```

2. **Set up a conda env:**
   ```
   module load anaconda3        # exact name may vary; module avail anaconda
   conda env create -f scripts/conda_env_template.yml -n ancestry
   conda activate ancestry
   bcftools --version
   ```

3. **Pin versions in your env file.** Edit `scripts/conda_env_template.yml` (or a copy in your repo) to specify exact versions:
   ```yaml
   name: ancestry
   channels:
     - bioconda
     - conda-forge
   dependencies:
     - python=3.11
     - bcftools=1.17
     - pandas=2.1
     - numpy=1.26
   ```
   Commit this file. It's a reproducibility artifact.

4. **Activate the env inside batch scripts.** The conda shell init from your `.bashrc` doesn't always fire in batch jobs — be explicit:
   ```bash
   #!/bin/bash
   #$ -cwd
   #$ -l h_data=8G,h_rt=02:00:00

   # Re-init conda for non-interactive shells:
   . $(conda info --base)/etc/profile.d/conda.sh
   conda activate ancestry

   bcftools view ...
   ```
   If the `conda info --base` route doesn't work, fall back to the explicit path printed by `module show anaconda3`.

5. **Mamba** is conda-compatible but solves environments much faster. Install with `conda install -n base -c conda-forge mamba`, then use `mamba env create -f ...` everywhere.

## Proficiency check

[checks/10-environments.md](../checks/10-environments.md).

## Go deeper

- Hoffman2 software guide: https://www.hoffman2.idre.ucla.edu/software/
- `conda env export --from-history -n ancestry > env.lock.yml` to capture exactly what you installed (not what got pulled in as dependencies).
- For tools not on bioconda, sometimes a `module` is the only sane option — don't fight to put everything in conda.
