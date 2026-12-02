library(tidyverse)
library(vegan)

# Load the raw NEON data
microbes <- readRDS("niwot_microbes_raw.RDS")
# Function to clean microbial data
clean_microbes <- function(taxonomy, metadata, group) {
  
  # Keep relevant sample metadata
  metadata_clean <- metadata %>%
    filter(sequenceCountQF == "OK") %>%
    select(
      dnaSampleID,
      plotID,
      collectDate,
      sampleFilteredReadNumber,
      sequenceCountQF
    ) %>%
    distinct(dnaSampleID, .keep_all = TRUE)
  
  # Join taxonomy and metadata
  joined_data <- taxonomy %>%
    inner_join(metadata_clean, by = "dnaSampleID") %>%
    mutate(
      individualCount = as.numeric(individualCount),
      collectDate = as.Date(collectDate)
    ) %>%
    filter(!is.na(individualCount))
  
  # Taxonomic levels to include
  taxonomic_ranks <- c(
    "phylum",
    "class",
    "order",
    "family",
    "genus"
  )
  
  # Convert taxonomic information to long format
  clean_data <- joined_data %>%
    pivot_longer(
      cols = all_of(taxonomic_ranks),
      names_to = "taxonomic_rank",
      values_to = "taxon"
    ) %>%
    mutate(
      taxon = replace_na(taxon, "Unclassified"),
      microbial_group = group
    ) %>%
    group_by(
      dnaSampleID,
      plotID,
      collectDate,
      sampleFilteredReadNumber,
      microbial_group,
      taxonomic_rank,
      taxon
    ) %>%
    summarise(
      abundance = sum(individualCount, na.rm = TRUE),
      .groups = "drop"
    ) %>%
    group_by(
      dnaSampleID,
      taxonomic_rank
    ) %>%
    mutate(
      relative_abundance = abundance / sum(abundance)
    ) %>%
    ungroup()
  
  return(clean_data)
}
# Clean bacterial data (16S)
niwot_bacteria_clean <- clean_microbes(
  taxonomy = microbes$mct_soilPerSampleTaxonomy_16S,
  metadata = microbes$mct_soilSampleMetadata_16S,
  group = "Bacteria"
)

# Clean fungal data (ITS)
niwot_fungi_clean <- clean_microbes(
  taxonomy = microbes$mct_soilPerSampleTaxonomy_ITS,
  metadata = microbes$mct_soilSampleMetadata_ITS,
  group = "Fungi"
)
# Inspect bacterial data
head(niwot_bacteria_clean)

# Inspect fungal data
head(niwot_fungi_clean)

# Check dimensions
dim(niwot_bacteria_clean)
dim(niwot_fungi_clean)
unique(niwot_bacteria_clean$taxonomic_rank)

unique(niwot_fungi_clean$taxonomic_rank)
niwot_bacteria_clean %>%
  filter(taxonomic_rank == "phylum") %>%
  group_by(dnaSampleID) %>%
  summarise(
    total_relative_abundance = sum(relative_abundance)
  ) %>%
  head()
# Function to calculate diversity
calculate_diversity <- function(clean_data) {
  
  clean_data %>%
    group_by(
      dnaSampleID,
      plotID,
      collectDate,
      microbial_group,
      taxonomic_rank
    ) %>%
    summarise(
      shannon_diversity = vegan::diversity(
        abundance,
        index = "shannon"
      ),
      
      taxonomic_richness = n_distinct(taxon),
      
      total_sequences = sum(abundance),
      
      .groups = "drop"
    )
}
bacteria_diversity <- calculate_diversity(
  niwot_bacteria_clean
)

fungi_diversity <- calculate_diversity(
  niwot_fungi_clean
)
niwot_diversity <- bind_rows(
  bacteria_diversity,
  fungi_diversity
)

head(niwot_diversity)
# Save bacterial data
saveRDS(
  niwot_bacteria_clean,
  "niwot_bacteria_clean.RDS"
)

# Save fungal data
saveRDS(
  niwot_fungi_clean,
  "niwot_fungi_clean.RDS"
)

# Save combined diversity data
saveRDS(
  niwot_diversity,
  "niwot_diversity.RDS"
)
dim(niwot_bacteria_clean)
dim(niwot_fungi_clean)

head(niwot_diversity)

summary(niwot_bacteria_clean$relative_abundance)
unique(niwot_bacteria_clean$microbial_group)
unique(niwot_fungi_clean$microbial_group)
unique(niwot_diversity$microbial_group)
saveRDS(niwot_bacteria_clean, "niwot_bacteria_clean.RDS")
saveRDS(niwot_fungi_clean, "niwot_fungi_clean.RDS")
saveRDS(niwot_diversity, "niwot_diversity.RDS")
install.packages(c("shiny", "tidyverse", "vegan"))
library(shiny)
library(tidyverse)
library(vegan)
