#!/bin/bash
# 13_piRNA_gene_overlap.sh
set -euo pipefail

GENE_BED=reference/candidate_genes.bed
TE_BED=reference/transposable_elements.bed
PIRNA_BED=results/07_piRNA/diff_pirna.bed
OUT=results/09_integrated_network
mkdir -p ${OUT}

bedtools slop -i ${GENE_BED} -g reference/genome.size -b 50000 > ${OUT}/candidate_genes_50kb.bed
bedtools intersect -a ${OUT}/candidate_genes_50kb.bed -b ${TE_BED} > ${OUT}/candidate_genes_50kb_TE_overlap.bed
bedtools intersect -a ${PIRNA_BED} -b ${OUT}/candidate_genes_50kb_TE_overlap.bed -wa -wb > ${OUT}/piRNA_gene_overlap.txt
