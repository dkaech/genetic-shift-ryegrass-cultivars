# Purpose: Load required packages and define paths

# delete all objects from environment
rm(list = ls())

cat("\n\nAll objects deleted!\n\n")
cat("--------------------\n\n")

# Package loading ---------------------------------------------------------

# Load packages
cat("Loading packages...\n")
# Required packages
pkgs <- c(
  # Used
  "dplyr", "tidyr", "stringr", "ggplot2",
  "plotly", "purrr", "conflicted", "poolfstat", 
  "vegan", "adegenet", "patchwork", "ggrepel", 
  "tibble", "scales", "kableExtra", "lmerTest"
)

# Get the names installed packages
inst_pkgs <- installed.packages()[, "Package"]

# Install required packages from CRAN
req_pkgs <- setdiff(pkgs, inst_pkgs)
if (length(req_pkgs) > 0) {
  install.packages(req_pkgs, clean = TRUE)
}

# Load necessary packages
suppressMessages(lapply(c(pkgs), library, character.only = TRUE))

# Save current session info
session_info <- sessionInfo()

# Remove obsolete variables
rm(inst_pkgs, req_pkgs)

cat("\nPackages loaded!\n\n")
cat("--------------------\n\n")

# Function to get lower triangle of matrix
get_lower_tri<-function(cormat){
  cormat[upper.tri(cormat)] <- NA
  return(cormat)
}

# Citation of packages
# map(pkgs, citation)
# Package versions
# sessionInfo()


# shared objects ---------------------------------------------------------

# Text sizes are defined for a figure 13 inches wide and scaled to the width specified
theme_fig <- function(width) {
  s <- width / 13
  theme(
    text = element_text(color = "black", size = 15 * s),
    axis.text = element_text(size = 13 * s),
    legend.text = element_text(size = 13 * s),
    legend.title = element_text(size = 15 * s),
    plot.title = element_text(size = 15 * s, face = "bold"),
    plot.tag = element_text(size = 20 * s, face = "bold")
  )
}
