#tcga-brca: clinical data acquisition

library(TCGAbiolinks)
library(dplyr)

#download clinical information
clinical <- GDCquery_clinic(
  project = "TCGA-BRCA",
  type = "clinical"
)

colnames(clinical)
head(clinical)

#save original clinical data
saveRDS(
  clinical,
  "data/raw/brca_clinical.rds"
)

write.csv(
  clinical,
  "data/raw/brca_clinical.csv",
  row.names = FALSE
)

message("Clinical data acquisistion complete!")