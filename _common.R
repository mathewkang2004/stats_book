# 1. Reproducibility: Ensures random numbers stay consistent
set.seed(123)

# 2. Knitr Options: Controls how code and plots appear
knitr::opts_chunk$set(
  echo = FALSE,         # Hide code by default (best for co-authors)
  message = FALSE,      # Hide messy start-up messages
  warning = FALSE,      # Hide R warnings
  comment = "#>",       # Prefix for R output
  collapse = TRUE,      # Combine code and output into one block
  fig.align = "center", # Center all images
  fig.width = 7,        # Standardize width
  fig.asp = 0.618,      # The "Golden Ratio" for aesthetically pleasing plots
  out.width = "80%"     # Scale images to 80% of the page width
)

# 3. Branding: Sets a consistent style for all your graphs
if (requireNamespace("ggplot2", quietly = TRUE)) {
  library(ggplot2)
  # Uses a clean white background for all graphs
  theme_set(theme_minimal(base_size = 12)) 
}

# 4. Data display: Limits how much text is printed for data frames
options(
  digits = 3,            # Rounds numbers to 3 decimal places
  dplyr.print_min = 6,   # Only show 6 rows of data
  dplyr.print_max = 6
)