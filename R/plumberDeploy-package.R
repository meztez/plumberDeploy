#' @keywords internal
#' @section Deprecation:
#' `plumberDeploy` is deprecated and no longer actively maintained.
#'
#' - For deploying `plumber2` (`_server.yml`) APIs to DigitalOcean, see the
#'   `buoyant` package (<https://github.com/posit-dev/buoyant>).
#' - For modern multi-cloud deployments, containerize your API with Docker
#'   (using Posit Package Manager binaries) and deploy to a managed container
#'   platform (Google Cloud Run, Azure Container Apps, AWS App Runner / Lambda,
#'   DigitalOcean App Platform) or Posit Connect.
"_PACKAGE"

warn_deprecated <- function(what, env = parent.frame(), user_env = parent.frame(2)) {
  lifecycle::deprecate_warn(
    when = "0.2.2",
    what = what,
    details = c(
      "The `plumberDeploy` package is deprecated and no longer actively maintained.",
      "i" = "For deploying `plumber2` (`_server.yml`) APIs to DigitalOcean, use the `buoyant` package (<https://github.com/posit-dev/buoyant>).",
      "i" = "For modern multi-cloud deployments, containerize your API with Docker and deploy to a managed container service (Cloud Run, Azure Container Apps, AWS App Runner/Lambda, DigitalOcean App Platform) or Posit Connect."
    ),
    id = "plumberDeploy-deprecated",
    env = env,
    user_env = user_env
  )
}
