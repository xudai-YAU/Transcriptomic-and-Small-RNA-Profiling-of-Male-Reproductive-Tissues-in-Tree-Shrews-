# 09_pca_correlation_heatmap.R
library(ggplot2)
library(pheatmap)
library(readr)

expr <- read.csv("results/03_expression_matrix/testis_vst_matrix.csv", row.names = 1, check.names = FALSE)
meta <- read_csv("metadata/sample_groups_testis.csv")

pca <- prcomp(t(expr), scale. = TRUE)
df <- data.frame(sample = rownames(pca$x),
                 PC1 = pca$x[,1],
                 PC2 = pca$x[,2])
df$group <- meta$group[match(df$sample, meta$sample)]

ggplot(df, aes(PC1, PC2, color = group, label = sample)) +
  geom_point(size = 4) +
  geom_text(vjust = -0.8) +
  theme_bw()

ggsave("results/figures/testis_PCA.pdf", width = 6, height = 5)

cor_mat <- cor(expr, method = "pearson")
anno <- data.frame(Group = meta$group)
rownames(anno) <- meta$sample
pheatmap(cor_mat, annotation_col = anno, annotation_row = anno,
         filename = "results/figures/testis_correlation_heatmap.pdf")
