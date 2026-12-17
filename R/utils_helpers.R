##########################################################################################
#
##########################################################################################
#' Scaling constant from a select input
#'
#' Turns the value of a Scaling Constant (or Item Response Function) select
#' input, \code{"1"} or \code{"2"}, into the scaling constant \eqn{D} of the
#' logistic function.
#'
#' @param choice Character, \code{"1"} or \code{"2"}.
#'
#' @return 1 for \code{"1"}, and 1.702 for \code{"2"}, which makes the logistic
#'   curve almost coincide with the normal ogive.
#'
#' @noRd
#'
#' @examples
#' compute_scaling_constant(choice = "2")
#' #> [1] 1.702
compute_scaling_constant <- function(choice) {
  switch(choice,
    "1" = 1,
    "2" = 1.702
  )
}
##########################################################################################
#
##########################################################################################
#' Axis title of an ability dimension
#'
#' The symbol of a dimension, with the name typed in by the user in front of it
#' when there is one, for example \code{"Math (theta1)"}.
#'
#' @param name Character, the name typed in; blank or \code{NULL} for none.
#' @param symbol Character, the symbol of the dimension.
#'
#' @return A character string.
#'
#' @noRd
#'
#' @examples
#' generate_axis_title(name = "Math", symbol = "theta1")
#' #> [1] "Math (theta1)"
#' generate_axis_title(name = " ", symbol = "theta1")
#' #> [1] "theta1"
generate_axis_title <- function(name, symbol) {
  if (is.null(name) || trimws(name) == "") symbol else paste0(name, " (", symbol, ")")
}
##########################################################################################
#
##########################################################################################
#' Horizontal line across a plotly plot
#'
#' A shape for the \code{shapes} argument of \code{plotly::layout()}, across
#' the whole width of the plot.
#'
#' @param y Height of the line, in the units of the y axis.
#' @param color Color of the line.
#'
#' @return A list describing a plotly line shape.
#'
#' @noRd
#'
#' @examples
#' plotly::layout(plotly::plot_ly(), shapes = list(generate_hline_shape(y = 0.5)))
generate_hline_shape <- function(y, color = "gray") {
  list(type = "line", xref = "paper", x0 = 0, x1 = 1, y0 = y, y1 = y, line = list(color = color, width = 1))
}
##########################################################################################
#
##########################################################################################
#' Vertical line across a plotly plot
#'
#' A shape for the \code{shapes} argument of \code{plotly::layout()}, across
#' the whole height of the plot.
#'
#' @param x Position of the line, in the units of the x axis.
#' @param color Color of the line.
#' @param dash Line style: \code{"solid"}, \code{"dot"}, \code{"dash"}, ...
#'
#' @return A list describing a plotly line shape.
#'
#' @noRd
#'
#' @examples
#' plotly::layout(plotly::plot_ly(),
#'   shapes = list(generate_vline_shape(x = 0, color = "red", dash = "dash"))
#' )
generate_vline_shape <- function(x, color, dash = "solid") {
  list(type = "line", yref = "paper", y0 = 0, y1 = 1, x0 = x, x1 = x, line = list(color = color, dash = dash, width = 1))
}
##########################################################################################
#
##########################################################################################
#' Colors of the response categories
#'
#' The first colors of the ColorBrewer Set2 palette, which plotly uses by
#' default for a few categories; naming them avoids the warning plotly gives
#' when a plot has fewer than three categories.
#'
#' @noRd
#'
#' @examples
#' \dontrun{
#' category_colours
#' }
category_colours <- c("#66C2A5", "#FC8D62", "#8DA0CB", "#E78AC3", "#A6D854")
##########################################################################################
#
##########################################################################################
#' Escape text for html
#'
#' For texts that go where html is read, such as plotly hover and legend text, which
#' may come from an uploaded csv.
#'
#' @param x A character vector.
#'
#' @return \code{x} with \code{&}, \code{<}, \code{>} and \code{"} as entities.
#' @noRd
#'
#' @examples
#' \dontrun{
#' escape_html(x = c("a < b & c", "say \"hi\""))
#' }
escape_html <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  gsub("\"", "&quot;", x, fixed = TRUE)
}
##########################################################################################
#
##########################################################################################
#' Show the chart of a slider tab first on phones
#'
#' Marks a \code{sidebarLayout()} with the class \code{plot-first}: where
#' Bootstrap stacks the sidebar above the main panel (screens narrower than
#' 576px), \code{mobile.css} puts the main panel, the chart, first and keeps it
#' at the top of the screen while the sliders scroll under it. Wider screens
#' are not changed.
#'
#' @param layout The tag of \code{shiny::sidebarLayout()}.
#'
#' @return \code{layout} with the class \code{plot-first}.
#' @noRd
#'
#' @examples
#' \dontrun{
#' layout <- shiny::sidebarLayout(
#'   sidebarPanel = shiny::sidebarPanel("sliders"),
#'   mainPanel = shiny::mainPanel("chart")
#' )
#' generate_plot_first_layout(layout = layout)
#' }
generate_plot_first_layout <- function(layout) {
  htmltools::tagAppendAttributes(layout, class = "plot-first")
}
