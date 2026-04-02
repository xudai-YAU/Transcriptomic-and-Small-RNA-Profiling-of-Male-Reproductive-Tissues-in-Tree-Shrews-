#!/bin/bash
# 05_miRNA_identification.sh
set -euo pipefail

IN=results/02_srnaseq_qc
OUT=results/06_miRNA
GENOME=reference/tree_shrew_genome.fa
MATURE=reference/known_mature_miRNA.fa
HAIRPIN=reference/known_hairpin_miRNA.fa
mkdir -p ${OUT}

for fq in ${IN}/*.filtered.fastq; do
    base=$(basename ${fq} .filtered.fastq)

    mapper.pl ${fq} -e -h -j -m -s ${OUT}/${base}_collapsed.fa -t ${OUT}/${base}_vs_genome.arf -p ${GENOME}

    miRDeep2.pl ${OUT}/${base}_collapsed.fa ${GENOME} ${OUT}/${base}_vs_genome.arf \
      ${MATURE} none ${HAIRPIN} -t mammal > ${OUT}/${base}.miRDeep2.log
done

quantifier.pl -p ${HAIRPIN} -m ${MATURE} -r ${IN}/sample.filtered.fastq -t mammal

seqkit fx2tab -n -l ${MATURE} > ${OUT}/miRNA_length_summary.txt

miranda mature_miRNA.fa candidate_gene_3UTR.fa -out miranda_results.txt
