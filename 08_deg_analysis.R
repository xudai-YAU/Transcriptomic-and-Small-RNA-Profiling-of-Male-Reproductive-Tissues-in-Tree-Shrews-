# 08_deg_analysis.R
library(DESeq2)
library(readr)
library(dplyr)

count_mat <- read.delim("results/03_expression_matrix/gene_counts.txt", comment.char = "#", check.names = FALSE)
rownames(count_mat) <- count_mat$Geneid
count_mat <- count_mat[, -(1:6)]

coldata <- read_csv("metadata/sample_groups_testis.csv")
coldata <- as.data.frame(coldata)
rownames(coldata) <- coldata$sample
count_mat <- count_mat[, rownames(coldata)]

keep <- rowSums(count_mat >= 5) >= 3
count_mat <- count_mat[keep, ]

dds <- DESeqDataSetFromMatrix(countData = round(count_mat),
                              colData = coldata,
                              design = ~ group)

dds <- DESeq(dds)
res <- results(dds, contrast = c("group", "R", "NR"))
res_df <- as.data.frame(res) %>%
  tibble::rownames_to_column("gene") %>%
  filter(!is.na(padj)) %>%
  mutate(sig = ifelse(abs(log2FoldChange) > 1 & padj < 0.05, "DEG", "NS"))

write_csv(res_df, "results/04_deg/testis_DEG_results.csv")

vsd <- vst(dds, blind = TRUE)
write.csv(assay(vsd), "results/03_expression_matrix/testis_vst_matrix.csv")
