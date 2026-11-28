#!/bin/bash
# Diagnostico (fora das medicoes): a diferenca entre T1 (kmeans_seq, ~47,1 s no
# atlantica13) e o MPI com P = 1 (~45,2 s, que o Slurm pos no atlantica14) vem
# do no ou do programa? Roda os dois programas, com o mesmo binding do P = 1,
# 3 vezes em cada no; os dois nos ao mesmo tempo.
# Linhas DIAG,<no>,<programa>,<repeticao>,<total em s>.
# Uso: sbatch -p LAD_geral -w atlantica13,atlantica14 slurm/diagnostico-nos.sbatch
#SBATCH --job-name=t4-diagnostico-nos
#SBATCH --nodes=2
#SBATCH --exclusive
#SBATCH --time=00:30:00
#SBATCH --output=resultados/%x-%j.out

source slurm/comum.sh
cabecalho
for no in $(scontrol show hostnames "$SLURM_JOB_NODELIST"); do
    (
        for rep in 1 2 3; do
            for prog in kmeans_seq kmeans_mpi; do
                t=$(srun -w "$no" -N 1 -n 1 -c 2 --cpu-bind=cores $SRUN_OPTS \
                         "./$prog" "${ARGS[@]}" | grep '^TEMPOS' | cut -d, -f7)
                echo "DIAG,$no,$prog,$rep,$t"
            done
        done
    ) &
done
wait
