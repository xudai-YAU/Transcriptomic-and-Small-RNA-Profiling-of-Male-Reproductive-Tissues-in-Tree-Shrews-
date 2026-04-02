# 12_miRNA_gene_network.R
library(readr)
library(dplyr)

deg <- read_csv("results/04_deg/testis_DEG_results.csv") %>%
  filter(abs(log2FoldChange) > 1, padj < 0.05)

candidate_genes <- read_lines("metadata/gene_sets/candidate_genes.txt")

miranda_res <- read_tsv("results/06_miRNA/miranda_results.tsv",
                        col_names = c("miRNA","gene","score","energy"))

network_edges <- miranda_res %>%
  filter(gene %in% candidate_genes) %>%
  distinct(miRNA, gene) %>%
  mutate(type = "miRNA-gene")

write_csv(network_edges, "results/09_integrated_network/miRNA_gene_edges.csv")
