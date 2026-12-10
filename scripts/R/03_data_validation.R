#data validation

library(SummarizedExperiment)
library(dplyr)

#load expression data
brca_se <- readRDS(
  "data/processed/brca_summarized_experiment.rds"
)

counts <- assay(brca_se, "unstranded")

metadata <- as.data.frame(colData(brca_se))

#Dimensions
cat("Genes:", nrow(counts), "\n")
cat("Samples:", ncol(counts), "\n")

#check for missing values
cat("Missing expression values:", sum(is.na(counts)), "\n")

#check for negative vlaues
cat("Negative counts:", sum(counts < 0), "\n")

#inspect sample types
print(table(metadata$sample_type, useNA = "ifany"))

#check duplicate sample identifiers
cat(
  "Duplucate samples:",
  sum(duplicated(colnames(counts))),
  "\n"
)

#check counts distribution
summary(as.vector(counts))

stopifnot(
  identical(colnames(counts), colnames(brca_se))
)

cat("Validation completed!\n")