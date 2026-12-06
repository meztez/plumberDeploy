
<!-- README.md is generated from README.Rmd. Please edit that file -->

# plumberDeploy

<!-- badges: start -->

[![Lifecycle:
deprecated](https://img.shields.io/badge/lifecycle-deprecated-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#deprecated)
[![R-CMD-check](https://github.com/meztez/plumberDeploy/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/meztez/plumberDeploy/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

> **Deprecated:** `plumberDeploy` is deprecated and no longer actively
> maintained.
>
> This package was originally extracted from `plumber` (\< 1.0) to
> preserve the legacy DigitalOcean VM (`do_*()`) deployment helpers.
> Modern R API deployments are better served by container-first tooling
> and the newer `plumber2` ecosystem.

## Recommended Alternatives

- **DigitalOcean for `plumber2` (`_server.yml`) APIs:** Use Posit’s
  [`buoyant`](https://github.com/posit-dev/buoyant) package, which is
  the direct successor inspired by `plumberDeploy`.
- **Multi-cloud container deployments (GCP, AWS, Azure, DigitalOcean):**
  Containerize your `plumber` or `plumber2` API with a `Dockerfile`
  (using [Rocker](https://rocker-project.org/) / [Posit Package
  Manager](https://packagemanager.posit.co/) Linux binaries and `renv`
  or `pak`) and deploy to a managed container platform:
  - **Google Cloud:** Cloud Run or GKE
  - **AWS:** App Runner, ECS Fargate, EKS, or Lambda (with the [AWS
    Lambda Web Adapter](https://github.com/aws/aws-lambda-web-adapter))
  - **Azure:** Azure Container Apps or AKS
  - **DigitalOcean:** App Platform
- **Managed R publishing:** [Posit
  Connect](https://posit.co/products/enterprise/connect) or [Posit
  Connect Cloud](https://connect.posit.cloud/).

------------------------------------------------------------------------

## Legacy Reference (Unmaintained)

The historical DigitalOcean droplet workflow below is preserved for
existing users only.

### Installation

``` r
# From CRAN (if available)
install.packages("plumberDeploy")

# Or from GitHub
# install.packages("pak")
pak::pak("meztez/plumberDeploy")
```

### Legacy DigitalOcean Droplet Setup

1.  Create a [DigitalOcean](https://www.digitalocean.com) account and
    validate it with `analogsea::account()`.
2.  Configure an SSH key on both your local machine
    (`ssh::ssh_key_info()`) and your DigitalOcean account
    (`analogsea::key_create()` or via the DigitalOcean dashboard).
    Verify that your local public key appears in
    `lapply(analogsea::keys(), "[[", "public_key")`.
3.  Confirm connectivity with `analogsea::droplets()`.
4.  Provision a droplet and deploy an API:

``` r
# ./api/plumber.R
#* @get /
function() {
  Sys.Date()
}
```

``` r
droplet <- plumberDeploy::do_provision(example = FALSE)

# Install any R / system packages your API requires on the droplet:
analogsea::ubuntu_apt_get_install(droplet, "libssl-dev", "libsodium-dev", "libcurl4-openssl-dev")
analogsea::install_r_package(droplet, c("readr", "remotes"))

plumberDeploy::do_deploy_api(droplet, "date", "./api/", port = 8000, docs = TRUE)
```

Navigate to `http://<IP_ADDRESS>/date/__docs__/` to view the API
documentation.
