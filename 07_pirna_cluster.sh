#!/bin/bash
# 07_pirna_cluster.sh
set -euo pipefail

IN=results/07_piRNA
OUT=results/07_piRNA/clusters
GENOME=reference/tree_shrew_genome.fa
mkdir -p ${OUT}

for bam in ${IN}/*.sorted.bam; do
    base=$(basename ${bam} .sorted.bam)

    proTRAC.pl \
      -map ${bam} \
      -genome ${GENOME} \
      -1Tor10A 0.5 \
      -1Tand10A 0.3 \
      -clsize 5000 \
      -o ${OUT}/${base}
done

bedtools intersect -c -a clusters.bed -b sample.sorted.bam > cluster_counts.txt
