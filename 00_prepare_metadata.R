
library(readr)
library(dplyr)

sample_info <- tibble(
  sample = c("NR_TE_1","NR_TE_2","NR_TE_3","R_TE_1","R_TE_2","R_TE_3"),
  tissue = "testis",
  group  = c("NR","NR","NR","R","R","R")
)

write_csv(sample_info, "metadata/sample_groups_testis.csv")
