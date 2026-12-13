# PCM-GPCM module - UI

Controls for the scaling constant, the discrimination and the four step
parameters of an item with five ordered categories, and its category
response curves.

## Usage

``` r
mod_gpcm_ui(id)
```

## Arguments

- id:

  Character. Module namespace id.

## Value

A `tagList` of Shiny UI elements.

## Examples

``` r
if (FALSE) { # \dontrun{
shiny::fluidPage(mod_gpcm_ui(id = "gpcm"))
} # }
```
