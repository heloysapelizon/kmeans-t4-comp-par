#!/bin/bash
# Configuracao seq-t1 (secao 5, item 1): versao sequencial em um no.
# Da T1 (numerador do speed-up), a fracao sequencial s (linha SEQFRAC, para o
# teto de Amdahl) e a referencia de equivalencia (linha RESULTADO, secao 4).
# Roda com o mesmo srun e o mesmo binding do P = 1 (roda 1: -c 2,
# --cpu-bind=cores): sem isso o Linux move o processo entre nucleos e sockets,
# a sequencial fica ~4% mais lenta que o MPI com P = 1 e a eficiencia passa
# de 1 (resultados/anteriores/t4-seq-t1-47932.out).
#SBATCH --job-name=t4-seq-t1
#SBATCH --nodes=1
#SBATCH --exclusive
#SBATCH --time=01:30:00
#SBATCH --output=resultados/%x-%j.out

source slurm/comum.sh
cabecalho
mostra_distribuicao 1
for rep in $(seq 1 "$REPS"); do
    echo "---- repeticao $rep"
    roda 1 ./kmeans_seq "${ARGS[@]}"
done
