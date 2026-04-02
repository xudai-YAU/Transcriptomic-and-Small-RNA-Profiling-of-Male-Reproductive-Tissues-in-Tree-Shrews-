# 11_wgcna.R
library(WGCNA)
library(readr)

options(stringsAsFactors = FALSE)
allowWGCNAThreads()

expr <- read.csv("results/03_expression_matrix/testis_vst_matrix.csv", row.names = 1, check.names = FALSE)
datExpr <- t(expr)

powers <- 1:20
sft <- pickSoftThreshold(datExpr, powerVector = powers, verbose = 5)

softPower <- 6
adjacency <- adjacency(datExpr, power = softPower)
TOM <- TOMsimilarity(adjacency)
dissTOM <- 1 - TOM

geneTree <- hclust(as.dist(dissTOM), method = "average")
dynamicMods <- cutreeDynamic(dendro = geneTree, distM = dissTOM,
                             deepSplit = 2, pamRespectsDendro = FALSE)
dynamicColors <- labels2colors(dynamicMods)

MEList <- moduleEigengenes(datExpr, colors = dynamicColors)
MEs <- MEList$eigengenes
merge <- mergeCloseModules(datExpr, dynamicColors, cutHeight = 0.25)
moduleColors <- merge$colors
MEs <- merge$newMEs

write.csv(moduleColors, "results/08_wgcna/testis_module_colors.csv")
write.csv(MEs, "results/08_wgcna/testis_module_eigengenes.csv")
