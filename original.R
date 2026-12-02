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
  token = Sys.getenv("eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2RhdGEubmVvbnNjaWVuY2Uub3JnLyIsImF1ZCI6Imh0dHBzOi8vZGF0YS5uZW9uc2NpZW5jZS5vcmcvYXBpL3YwLyIsImlhdCI6MTc5NjIzMjE2NiwiZXhwIjoxODI3NzY4MTY2LCJzdWIiOiJzdGVsbGEubmllZGVyYXVlckBjb2xvc3RhdGUuZWR1IiwiZW1haWwiOiJzdGVsbGEubmllZGVyYXVlckBjb2xvc3RhdGUuZWR1Iiwic2NvcGUiOiJyYXRlOnB1YmxpYyJ9.mMe2_t4GaX6FCcWHbRHJJ0GgTdSK-IYLnfn5dpTwJUuiYtbwnFni39wJQ84vAbpSgBhP3vR9XMcSqQ5QDT-jYQ")
)

names(microbes)

token <- Sys.getenv("eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2RhdGEubmVvbnNjaWVuY2Uub3JnLyIsImF1ZCI6Imh0dHBzOi8vZGF0YS5uZW9uc2NpZW5jZS5vcmcvYXBpL3YwLyIsImlhdCI6MTc5NjIzMjE2NiwiZXhwIjoxODI3NzY4MTY2LCJzdWIiOiJzdGVsbGEubmllZGVyYXVlckBjb2xvc3RhdGUuZWR1IiwiZW1haWwiOiJzdGVsbGEubmllZGVyYXVlckBjb2xvc3RhdGUuZWR1Iiwic2NvcGUiOiJyYXRlOnB1YmxpYyJ9.mMe2_t4GaX6FCcWHbRHJJ0GgTdSK-IYLnfn5dpTwJUuiYtbwnFni39wJQ84vAbpSgBhP3vR9XMcSqQ5QDT-jYQ")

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
