#' Count card rarity by grouping variable
#'
#' @param grouping_var A column to group by (unquoted).
#' @return A tibble with counts of each rarity by group.
#' @importFrom data.table as.data.table
#' @importFrom tidyr pivot_wider
#' @export
rarity_by_release <- function(grouping_var) {
  dat <- load_data()
  
  # Capture the column name as a string for data.table evaluation
  group_col <- deparse(substitute(grouping_var))
  
  # Fast data.table aggregation for count and percentage calculation
  dt <- data.table::as.data.table(dat)
  res_dt <- dt[, .N, by = c(group_col, "rarity")]
  res_dt[, pct := N / sum(N), by = group_col]
  
  # Convert back to a wide format tibble matching original expectations
  res_dt |> 
    dplyr::select(-N) |> 
    tidyr::pivot_wider(
      names_from = rarity,
      values_from = pct
    )
}