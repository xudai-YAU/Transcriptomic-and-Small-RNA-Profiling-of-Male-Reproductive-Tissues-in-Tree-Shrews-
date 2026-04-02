# 10_go_kegg_enrichment.R
library(clusterProfiler)
library(readr)
library(dplyr)

deg <- read_csv("results/04_deg/testis_DEG_results.csv") %>%
  filter(abs(log2FoldChange) > 1, padj < 0.05)

gene_list <- unique(deg$gene)

ego <- enrichGO(gene = gene_list, OrgDb = org.Tup.eg.db, keyType = "SYMBOL",
                 ont = "BP", pAdjustMethod = "BH", pvalueCutoff = 0.05)

ekegg <- enrichKEGG(gene = gene_list, organism = "xxx", pvalueCutoff = 0.05)

write.csv(as.data.frame(ego), "results/05_enrichment/testis_GO.csv")
write.csv(as.data.frame(ekegg), "results/05_enrichment/testis_KEGG.csv")
