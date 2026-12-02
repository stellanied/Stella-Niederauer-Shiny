install.packages(c(
  "neonUtilities",
  "tidyverse",
  "shiny",
  "vegan"
))

library(neonUtilities)
library(tidyverse)

install.packages("neonUtilities")
library(neonUtilities)

microbes <- loadByProduct(
  dpID = "DP1.10081.002",
  site = "NIWO",
  package = "expanded",
  include.provisional = TRUE,
  progress = TRUE,
  check.size = FALSE,
  token = Sys.getenv("mytoken")
names(microbes)

token <- Sys.getenv("mytoken")
nchar(token)
install.packages("usethis")


usethis::edit_r_environ()
token <- Sys.getenv("NEON_TOKEN")

nchar(token)
neonUtilities::tokenDate(token)


token <- Sys.getenv("NEON_TOKEN")


microbes <- neonUtilities::loadByProduct(
  dpID = "DP1.10081.002",
  site = "NIWO",
  package = "expanded",
  check.size = FALSE,
  token = token
)
saveRDS(
  microbes,
  "niwot_microbes_raw.RDS"
)

names(microbes)

names(microbes$mct_soilSampleMetadata_16S)


names(microbes$mct_soilSampleMetadata_ITS)


names(microbes$mct_soilPerSampleTaxonomy_16S)


names(microbes$mct_soilPerSampleTaxonomy_ITS)
head(microbes$mct_soilPerSampleTaxonomy_16S)

head(microbes$mct_soilPerSampleTaxonomy_ITS)

head(microbes$mct_soilSampleMetadata_16S)
dim(microbes$mct_soilPerSampleTaxonomy_16S)

dim(microbes$mct_soilPerSampleTaxonomy_ITS)
names(microbes$mct_soilPerSampleTaxonomy_16S)

names(microbes$mct_soilSampleMetadata_ITS)

head(microbes$mct_soilPerSampleTaxonomy_16S)

dim(microbes$mct_soilPerSampleTaxonomy_16S)
saveRDS(microbes, "niwot_microbes_raw.RDS")
