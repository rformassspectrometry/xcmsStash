library(pkgload)
test_that("test .onLoad", {
    ## collect options before and after loading the package
    ## use different R subprocesses based on loading context
    option_output <- {
        if (!is_dev_package("xcmsStash") || testthat:::in_covr()) {
            callr::r(function() {
                preOpts <- options()
                library(SpectraStash)
                testthat::expect_no_error(xcmsStash:::.onLoad())
                postOpts <- options()
                list(preOpts = preOpts, postOpts = postOpts)
            })
        } else if (is_dev_package("xcmsStash")) {
            callr::r(function() {
                preOpts <- options()
                devtools::load_all()
                testthat::expect_no_error(xcmsStash:::.onLoad())
                postOpts <- options()
                list(preOpts = preOpts, postOpts = postOpts)
            })
        }
    }
    expect_type(option_output, "list")
})
