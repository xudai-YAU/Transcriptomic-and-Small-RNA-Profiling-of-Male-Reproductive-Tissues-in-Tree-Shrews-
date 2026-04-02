# 14_integrated_network_export.R
library(readr)
library(dplyr)

mirna_edges <- read_csv("results/09_integrated_network/miRNA_gene_edges.csv")
pirna_overlap <- read_tsv("results/09_integrated_network/piRNA_gene_overlap.txt", col_names = FALSE)

pirna_edges <- pirna_overlap %>%
  transmute(source = X1, target = X8, type = "piRNA-gene")

mirna_edges2 <- mirna_edges %>%
  transmute(source = miRNA, target = gene, type = type)

all_edges <- bind_rows(mirna_edges2, pirna_edges) %>% distinct()

write_csv(all_edges, "results/09_integrated_network/integrated_network_edges.csv")
