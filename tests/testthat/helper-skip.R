skip_if_server_unavailable <- function() {
  url <- generate_url("02", "2023", "07", "TOTA")
  response <- tryCatch(
    {
      httr::HEAD(url, httr::timeout(5))
    },
    error = function(e) {
      skip(paste("Could not connect to the data mirror:", conditionMessage(e)))
    }
  )
  status <- httr::status_code(response)
  if (status == 429 || status >= 500) {
    skip(paste("Data mirror temporarily unavailable. HTTP", status))
  }
  if (status != 200) {
    stop("Expected a downloadable ZIP at ", url, " but received HTTP ", status)
  }
}
