# TODO

## Package

- **Help pages without examples**:
  [`validate_questionnaire_against_mirt()`](https://sedzinfo.github.io/golemirt/reference/validate_questionnaire_against_mirt.md)
  and
  [`write_questionnaire()`](https://sedzinfo.github.io/golemirt/reference/write_questionnaire.md).
- 26 of the 102 help pages have their examples in `\dontrun{}`.
- No `NEWS.md`. The version is still 0.0.0.9000.

## Release

- **The live app**: rebuild `manifest.json`, which still has the old
  `R/fct_plots.R` and `inst/app/www/mobile.js`, and deploy again, so
  that phones get the fixed charts.
