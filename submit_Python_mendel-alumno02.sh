#!/bin/bash
#SBATCH --job-name=reduc
#SBATCH --partition=hpc-bio-mendel
#SBATCH --chdir=/home/alumno02/lab-python
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --output=slurm-%j.out

module load anaconda/2025.06

for n in 10000000 100000000; do
    echo "===== $n elementos ====="
    time ipython reduc-operation-alumno02.ipynb $n
done
