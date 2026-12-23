# Changelog

## infoelectoral 1.0.4

- [`mesas()`](https://infoelectoral.spainelectoralproject.com/reference/mesas.md),
  [`municipios()`](https://infoelectoral.spainelectoralproject.com/reference/municipios.md),
  [`provincias()`](https://infoelectoral.spainelectoralproject.com/reference/provincias.md)
  and
  [`candidatos()`](https://infoelectoral.spainelectoralproject.com/reference/candidatos.md)
  now download election archives from the [infoelectoral
  mirror](https://github.com/hmeleiro/infoelectoral-mirror). The Spanish
  Ministry of the Interior remains the source of the data. Its website
  challenges automated downloads.
- Downloads use GitHub’s raw file endpoint. Function arguments and
  output formats are unchanged. Check the mirror’s coverage for the
  election and level you need.
