#!/bin/bash
#SBATCH --job-name=kmers
#SBATCH --partition=hpc-bio-mendel
#SBATCH --chdir=/home/alumno02/lab-python
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=slurm-%j.out

module load anaconda/2025.06

# Parametros: longitud_ADN valores_k num_secuencias longitudes
time ipython kmers-optimizado-alumno02.ipynb 1000000 6,10 1000 1000,3000
