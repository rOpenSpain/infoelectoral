# infoelectoral

<!-- badges: start -->

[![R-CMD-check](https://github.com/ropenspain/infoelectoral/workflows/R-CMD-check/badge.svg)](https://github.com/rOpenSpain/infoelectoral/actions) [![CRAN status](https://www.r-pkg.org/badges/version/infoelectoral)](https://CRAN.R-project.org/package=infoelectoral) [![License: GPL-2](https://img.shields.io/badge/license-GPL--2-blue.svg)](https://cran.r-project.org/web/licenses/GPL-2) [![rOS-badge](https://ropenspain.github.io/rostemplate/reference/figures/ropenspain-badge.svg)](https://ropenspain.es/)
[![Spain Electoral Project](https://img.shields.io/badge/Spain%20Electoral-Project-red?style=flat-square)](https://spainelectoralproject.com)

<!-- badges: end -->

[infoelectoral](https://infoelectoral.spainelectoralproject.com/) is an R package for importing electoral results published by Spain's [Ministry of the Interior](https://infoelectoral.interior.gob.es/es/inicio/). It reads results at polling station, municipality and constituency level, depending on the files available for each election.

Since version 1.0.4 the package downloads the archives from a [public mirror on GitHub](https://github.com/hmeleiro/infoelectoral-mirror) because the Ministry's website challenges automated downloads. The mirror lists its current coverage and the Ministry's terms of reuse.

## Installation

You can install the latest stable version from CRAN:

``` r
install.packages("infoelectoral")
```

You can install the development version from GitHub:

``` r
devtools::install_github("ropenspain/infoelectoral")
```

## Overview

[infoelectoral](https://infoelectoral.spainelectoralproject.com/) has four functions:

-   `mesas()` downloads the electoral results data of the selected election at the polling station level.
-   `municipios()` downloads the electoral results data of the selected election at the municipality level.
-   `provincias()` downloads the electoral results data of the selected election at the constituency level.
-   `candidatos()` downloads the candidates data of the selected elections.

The package also includes some [datasets](https://infoelectoral.spainelectoralproject.com/reference/index.html#datasets) with the official names of the territorial units and the election dates.

## Basic usage

``` r
library(infoelectoral)
df <- municipios(tipo_eleccion = "congreso", anno = 1982, mes = "10")
```

## Learn more

For a a extended example of how all functions work please check the vignettes:

-   [Get started](https://infoelectoral.spainelectoralproject.com/articles/infoelectoral.html)
-   [Using infoelectoral to make electoral maps](https://infoelectoral.spainelectoralproject.com/articles/municipios.html)
