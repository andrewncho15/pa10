#' Find Pokémon by name pattern
#'
#' @param poke_name A character string to match against Pokémon names.
#' @return A tibble of matching Pokémon card names and their flavor text.
#' @importFrom dplyr filter select distinct
#' @importFrom stringr str_detect str_to_title
#' @export
find_poke <- function(poke_name) {
  dat <- load_data()
  poke_name <- stringr::str_to_title(poke_name)
  
  dat |>
    dplyr::filter(stringr::str_detect(name, poke_name)) |>
    dplyr::select(name, flavorText) |>
    dplyr::distinct()
}

#' Find multiple Pokémon by name patterns
#'
#' @param poke_names A character vector of name patterns.
#' @return A tibble of matching Pokémon card names and flavor text.
#' @export
find_many_pokes <- function(poke_names) {
  dat <- load_data()
  
  # Clean names to Title Case and keep only unique values to optimize regex string
  cleaned_names <- unique(stringr::str_to_title(poke_names))
  
  # Combine elements into a single regex OR pipe: "Slowpoke|Bulbasaur|Oddish"
  pattern <- paste0(cleaned_names, collapse = "|")
  
  # Filter everything in a single, lightning-fast vectorized pass
  dat |>
    dplyr::filter(stringr::str_detect(name, pattern)) |>
    dplyr::select(name, flavorText) |>
    dplyr::distinct()
}