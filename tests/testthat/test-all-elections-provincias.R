library(dplyr)
library(infoelectoral)

download_all <- function() {
  # Keep dates without a provincial ZIP out of the download test.
  fechas_elecciones <- fechas_elecciones %>%
    filter(!(tipo_eleccion == "europeas" &
      paste(anno, mes, sep = "-") %in% c("1985-12", "2024-06"))) %>%
    mutate(tipo_eleccion = ifelse(tipo_eleccion == "generales", "congreso", tipo_eleccion))

  data <- NULL
  for (i in 1:nrow(fechas_elecciones)) {
    t <- fechas_elecciones$tipo_eleccion[i]
    a <- fechas_elecciones$anno[i]
    m <- fechas_elecciones$mes[i]

    tmp <- provincias(t, a, m)
    expect_true(is.data.frame(tmp) && nrow(tmp) > 0, info = paste(t, a, m))

    data <- rbind(data, tmp)
  }

  return(data)
}


test_that("Download all elections provincias", {
  skip_on_cran()
  skip_if_server_unavailable()
  expect_warning(download_all(), regexp = NA)
})
