# plumberDeploy 0.2.2

* **Deprecated:** `plumberDeploy` is now deprecated and no longer actively maintained. All exported `do_*()` functions emit a `lifecycle` deprecation warning directing users to [`buoyant`](https://github.com/posit-dev/buoyant) (for `plumber2` / `_server.yml` deployments on DigitalOcean), container-based cloud deployments (Docker + Posit Package Manager binaries), or Posit Connect.
* Fixed `keyfile` scoping bug in `do_provision()` when provisioning an existing droplet (#47).
* Fixed argument validation order and multi-record `nslookup` handling in `do_configure_https()`.
* Fixed empty output handling and `...` forwarding in `do_deploy_api()`.
* Added `plumber` to `Suggests` and improved error message when `example = TRUE` without `plumber` installed (#40).
* Updated minimum R version to `R (>= 4.1.0)`, removed unused `LazyData` field, and updated GitHub Actions to `r-lib/actions` v2 with `pak` (#22).
* Updated `do_provision()` to use Ubuntu 24.04 LTS, Posit R binaries, Posit Package Manager binaries, and snap-based `certbot`.

# plumberDeploy 0.2.1

* Added `do_ip` for example to get IP address to browse.

# plumberDeploy 0.2.0

* Submitted to CRAN.
* Added `do_install_plumber` function.
* Fix `do_deploy_api` using localPath `./`.
* Print api url to console after successful `do_deploy_api`.
* Set Dpkg::Options to `--force-confnew` to avoid prompt during apt-get update.

# plumberDeploy 0.1.4

* Removed `swagger` as an argument for deployment.
* Added checks to see if the application was already present.

# plumberDeploy 0.1.3

* Added a `NEWS.md` file to track changes to the package.
* Added passthrough for `do_deploy_api` so that `keyfile` works, fixing #12 (@muschellij2).
