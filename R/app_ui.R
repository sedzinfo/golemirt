##########################################################################################
#
##########################################################################################
#' The application User-Interface
#'
#' Defines the top-level navbar layout: a Models menu with one tab per IRT
#' model, an Estimation menu with one tab per estimation method, a CAT tab
#' with an adaptive test (\code{mod_cat_ui()}), each tab being a Shiny module,
#' and an About tab with the acknowledgments
#' (\code{mod_about_ui()}). The page uses Bootstrap 5, whose classes the cookie
#' banner of consent.js is styled with, and whose dark color mode the dark mode
#' button of \code{dark_mode.js} switches on.
#'
#' @param request Internal parameter for \code{shiny}. DO NOT REMOVE.
#' @param analytics \code{TRUE} to add Google Analytics, with its cookie banner
#'   (see \code{analytics_resources()}) and a footer with the links of the
#'   banner (see \code{analytics_footer()}).
#' @param keep_alive \code{TRUE} to ping the server every 15 seconds while the
#'   page is open, so that proxies do not close idle connections; the hidden
#'   \code{keep_alive} output answers the pings.
#'
#' @return A \code{tagList}: the head of the page, the navbar page and, with
#'   \code{keep_alive}, the hidden output.
#'
#' @import shiny
#' @noRd
#'
#' @examples
#' \dontrun{
#' shiny::shinyApp(ui = app_ui, server = app_server)
#' }
app_ui <- function(request, analytics = FALSE, keep_alive = TRUE) {
  tagList(
    add_external_resources(analytics, keep_alive),
    navbarPage(
      # the full title from 768px wide; on phones a short one, which leaves room for the menu button
      title = tagList(
        span(class = "d-none d-md-inline", "IRT Models and Estimation based on irtDemo"),
        span(class = "d-md-none", "IRT Explorer")
      ),
      windowTitle = "IRT Explorer",
      collapsible = TRUE,
      # Bootstrap 5, whose classes the cookie banner of consent.js is styled with, and whose dark
      # color mode dark_mode.js switches on
      theme = bslib::bs_theme(version = 5),
      footer = if (analytics) analytics_footer(),
      navbarMenu(
        "Models",
        tabPanel("Rasch-4PL", mod_rasch_4pl_ui("rasch_4pl")),
        tabPanel("PCM-GPCM", mod_gpcm_ui("gpcm")),
        tabPanel("GRM", mod_grm_ui("grm")),
        tabPanel("RSM-GRSM", mod_grsm_ui("grsm")),
        tabPanel("NRM", mod_nrm_ui("nrm")),
        tabPanel("TIRT", mod_tirt_ui("tirt")),
        tabPanel("MIRT Dichotomous", mod_mirt_ui("mirt"))
      ),
      navbarMenu(
        "Estimation",
        tabPanel("MLE Rasch", mod_mle_rasch_ui("mle_rasch")),
        tabPanel("MLE 2PL", mod_mle_2pl_ui("mle_2pl")),
        tabPanel("MLE 3PL", mod_mle_3pl_ui("mle_3pl")),
        tabPanel("EAP-MAP Rasch", mod_eap_map_ui("eap_map"))
      ),
      tabPanel("CAT", mod_cat_ui("cat")),
      tabPanel("About", mod_about_ui("about"))
    ),
    if (keep_alive) div(style = "display:none", textOutput("keep_alive"))
  )
}
##########################################################################################
#
##########################################################################################
#' Address and description of the live app, for search engines and link previews
#'
#' Used by \code{add_external_resources()} for the description that search
#' engines show and the Open Graph tags of the preview that other sites show
#' for a link to the app. \code{title} is the window title that
#' \code{app_ui()} gives the page, and \code{image} the first screenshot of the
#' README.
#'
#' @noRd
#'
#' @examples
#' \dontrun{
#' app_meta$url
#' app_meta$title
#' }
app_meta <- list(
  url = "https://sedzinfo-golemirt.share.connect.posit.cloud/",
  title = "IRT Explorer",
  description = "Learn item response theory with interactive charts of the response curves of IRT models and of how abilities and item parameters are estimated.",
  image = "https://raw.githubusercontent.com/sedzinfo/golemirt/main/man/figures/golemirt1.png"
)
##########################################################################################
#
##########################################################################################
#' Add external resources to the application
#'
#' Serves \code{inst/app/www} at \code{www/} and adds to the head of the page
#' the description and Open Graph tags of \code{app_meta}, the favicon, the
#' stylesheet of the app, the dark mode (\code{dark_mode.css},
#' \code{dark_mode.js}), the phone layout (\code{mobile.css}: charts sized to the
#' screen, the chart above the sliders and kept in view, sideways-scrolling
#' tabs, larger slider handles; \code{mobile.js}: page scrolling over 2D charts
#' on touch screens) and, when asked, the script that pings the server
#' (\code{keep_alive.js}) and the analytics scripts. Each file is added by
#' name, so a new file in \code{inst/app/www} must be added here too.
#'
#' @param analytics \code{TRUE} to add the scripts of
#'   \code{analytics_resources()}.
#' @param keep_alive \code{TRUE} to add \code{keep_alive.js}.
#'
#' @return A \code{head} tag.
#'
#' @import shiny
#' @importFrom golem add_resource_path favicon bundle_resources
#' @noRd
#'
#' @examples
#' \dontrun{
#' # called from inside app_ui():
#' shiny::tagList(add_external_resources(analytics = TRUE), shiny::fluidPage())
#' }
add_external_resources <- function(analytics = FALSE, keep_alive = TRUE) {
  addResourcePath("www", app_sys("app/www"))
  tags$head(
    tags$meta(name = "description", content = app_meta$description),
    tags$meta(property = "og:type", content = "website"),
    tags$meta(property = "og:site_name", content = "sedzinfo"),
    tags$meta(property = "og:title", content = app_meta$title),
    tags$meta(property = "og:description", content = app_meta$description),
    tags$meta(property = "og:url", content = app_meta$url),
    tags$meta(property = "og:image", content = app_meta$image),
    tags$meta(name = "twitter:card", content = "summary_large_image"),
    tags$link(rel = "icon", type = "image/svg+xml", href = "www/favicon.svg"),
    shared_css(),
    tags$link(rel = "stylesheet", href = "www/dark_mode.css"),
    tags$link(rel = "stylesheet", href = "www/mobile.css"),
    tags$script(src = paste0(shared_url, "dark_mode.js")),
    tags$script(src = "www/mobile.js"),
    if (keep_alive) tags$script(src = paste0(shared_url, "keep_alive.js")),
    if (analytics) analytics_resources()
  )
}
