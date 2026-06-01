# Create a hidden package environment to hold cached data
.pkgenv <- new.env(parent = emptyenv())

#' Load bundled Pokémon TCG dataset
#'
#' @return A data.table containing Pokémon TCG data.
#' @export
load_data <- function() {
  # If data is already cached, return it instantly
  if (exists("pokemon_data", envir = .pkgenv)) {
    return(.pkgenv$pokemon_data)
  }
  
  path <- "https://www.dropbox.com/scl/fi/tnl4wcmgduu3bnmmllz2u/pokemon_cards.csv?rlkey=h7evg3hr4ckzqrxrzoy458ojs&st=uzrlktbc&dl=1"
  
  # data.table::fread is blazingly fast and natively handles URLs
  dat <- data.table::fread(path, showProgress = FALSE)
  
  # Cache it for all future function calls
  .pkgenv$pokemon_data <- dat
  return(dat)
}