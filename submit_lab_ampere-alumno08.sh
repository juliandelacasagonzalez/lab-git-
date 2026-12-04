#!/bin/bash
#SBATCH -p hpc-bio-ampere
#SBATCH --chdir=/home/alumno08/dia3-git/lab-git
#SBATCH -J cut_fastq_alumno08
#SBATCH --ntasks=4

# Lanza en paralelo (4 procesos) el corte de cada fichero .fastq
for f in *.fastq; do
    srun -n 1 --exclusive ./file-cut.sh "$f" &
done

# Espera a que terminen los 4 procesos antes de finalizar el trabajo
wait
echo "Corte paralelo finalizado."
