# 01_clean_data.R
# Cleans the raw GAMA nitrate data and writes one row per well to
# output/clean_GAMA.csv. Run this script before rendering the blog post.

# Load packages
library(tidyverse) 

# Load raw GAMA data (not tracked in the repo; see README for download steps)
df <- read_csv(here::here("data", "GAMA_wells", "WELL_NO3N.csv"))


# Create a list of unnecessary columns
remove_cols <- c(
  "GM_TOP_DEPTH_OF_SCREEN_FT",
  "GM_BOTTOM_DEPTH_OF_SCREEN_FT",
  "GM_ALTWELL_ID1",
  "GM_ALTWELL_ID2",
  "GM_ALTWELL_ID3",
  "SRC_RESULT_MODIFIER",
  "SRC_RESULT",
  "SRC_CHEMICAL_UNITS",
  "SRC_REPORTING_LIMIT",
  "SRC_SAMP_COLLECTION_DATE",
  "SRC_SAMP_COLLECTION_TIME",
  "SRC_ANALYSIS_DATE",
  "SRC_ANALYTICAL_METHOD",
  "SRC_LAB_NOTE",
  "SRC_LATITUDE",
  "SRC_LONGITUDE",
  "SRC_DATUM",
  "SRC_WELL_DEPTH_FT",
  "SRC_TOP_DEPTH_OF_SCREEN_FT",
  "SRC_BOTTOM_DEPTH_OF_SCREEN_FT",
  "SRC_WELL_CATEGORY"
)

df_clean <- df |>

  # Remove nitrite rows mislabeled as nitrate
  filter(is.na(SRC_CHEMICAL) | SRC_CHEMICAL != "Nitrogen, Nitrite-N") |>

  # Remove irrelevant columns to reduce computational load
  select(-all_of(remove_cols)) |>

  # Keep domestic and monitoring wells
  filter(GM_WELL_CATEGORY %in% c("Domestic", "Monitoring")) |>

  # Create time columns and flags used for filtering
  mutate(
    DATE = mdy(GM_SAMP_COLLECTION_DATE),
    YEAR = as.integer(year(DATE)),
    MONTH = as.integer(month(DATE)),
    DEPTH_MISSING = is.na(GM_WELL_DEPTH_FT) | GM_WELL_DEPTH_FT <= 0,
    NON_DETECT = GM_RESULT_MODIFIER %in% c("<")
  )

# Remove missing and invalid values
well_na <- df_clean |>

  # Set non-detects to 0
  mutate(GM_RESULT = if_else(NON_DETECT, 0, GM_RESULT)) |>

  # Remove wells with missing or invalid depths
  filter(!DEPTH_MISSING) |>

  # Drop rows with no result
  drop_na(GM_RESULT) |>

  # Limit to a recent timeline
  filter(YEAR >= 2010, YEAR <= 2025)

# Collapse duplicate reports from the same well on the same date
well_clean <- well_na |>

  # Group rows from the same well on the same date
  group_by(GM_WELL_ID, DATE) |>

  summarize(
    GM_RESULT = mean(GM_RESULT),  
    across(
      c(GM_WELL_CATEGORY, GM_WELL_DEPTH_FT, GM_LATITUDE, GM_LONGITUDE),
      first
    ),
    .groups = "drop"  
  )

# One row per well
gw_wells <- well_clean |>

  # Group by well to summarize its sampling history
  group_by(GM_WELL_ID) |>

  summarize(
    WELL_CAT = first(GM_WELL_CATEGORY),
    DEPTH_FT = first(GM_WELL_DEPTH_FT),
    LAT = first(GM_LATITUDE),
    LON = first(GM_LONGITUDE),
    N_SAMPLES = n(),
    NITRATE_AVG = mean(GM_RESULT),
    NITRATE_MED = median(GM_RESULT),
    .groups = "drop"
  ) |>

  # Flag wells whose average exceeds the EPA standard (10 mg/L nitrate as N)
  mutate(EXCEED_EPA = NITRATE_AVG > 10)

# Save cleaned data
dir.create(here::here("output"), showWarnings = FALSE)
write_csv(gw_wells, here::here("output", "clean_GAMA.csv"))