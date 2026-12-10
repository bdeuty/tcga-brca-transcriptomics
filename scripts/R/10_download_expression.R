##TCGA-BRCA: RNA-seq Data Aquisition

library(TCGAbiolinks)
library(SummarizedExperiment)
library(dplyr)

project <- "TCGA-BRCA"

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)

#Query GDC
query <- GDCquery(
  project = project,
  data.category = "Transcriptome Profiling",
  data.type = "Gene Expression Quantification",
  workflow.type = "STAR - Counts",
  sample.type = c("Primary Tumor", "Solid Tissue Normal")
)

#inspect files before download
getResults(query) |> head()

#Download expression data
GCDdownload(
  query = query,
  method = "api",
  directory = "data/raw",
  files.per.chunk = 10
)

#prepare expression data
brca_se <- GDCprepare(
  query = query,
  directory = "data/raw",
  summarizedExperiment = TRUE
)

#inspect data
print(brca_se)

#inspect available assays
assayNames(brca_se)

#Extract raw unstranded counts
counts <- assay(brca_se, "unstranded")

#extract sample metadata
metadata <- as.data.frame(colData(brca_se))

#save data
saveRDS(
  brca_se,
  "data/processed/brca_summarized_experiment.rds"
)

saveRDS(
  counts,
  "data/processed/brca_raw_counts.rds"
)

write.csv(
  metadata,
  "data/processed/brca_sample_metadata.csv",
  row.names = FALSE
)

#record aquisition information
writeLines(
  capture.output(sessionInfo()),
  "data/processed/session_ino.txt"
)

message("TCGA-BRCA expression data acquisition complete!")