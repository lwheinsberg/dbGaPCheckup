test_that("complete_check names Information entries correctly", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  r <- suppressMessages(complete_check(DD.dict.A, DS.data.A,
                                       non.NA.missing.codes = c(-9999, -4444)))
  expect_equal(nrow(r), 17)
  expect_equal(names(r$Information)[16], "ascii_check.Info")
  expect_equal(names(r$Information)[17], "missing_value_check.Info")
})

test_that("check_report does not claim all checks passed when a check warns", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  DS <- DS.data.A
  DS$SUBJECT_ID[2] <- DS$SUBJECT_ID[1]
  out <- capture.output(check_report(DD.dict.A, DS,
                                     non.NA.missing.codes = c(-9999, -4444)))
  expect_false(any(grepl("All 17 checks passed", out)))
  expect_true(any(grepl("16 of 17 checks passed", out)))
})

test_that("check_report says all checks passed on clean data", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  out <- capture.output(check_report(DD.dict.A, DS.data.A,
                                     non.NA.missing.codes = c(-9999, -4444)))
  expect_true(any(grepl("All 17 checks passed", out)))
})

test_that("id_first_dict does not duplicate SUBJECT_ID", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  expect_message(u <- id_first_dict(DD.dict.A), "already the first")
  expect_equal(nrow(u), nrow(DD.dict.A))
})

test_that("reorder functions return input unchanged when nothing to fix", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  expect_message(a <- reorder_dictionary(DD.dict.A, DS.data.A))
  expect_identical(a, DD.dict.A)
  expect_message(b <- reorder_data(DD.dict.A, DS.data.A))
  expect_identical(b, DS.data.A)
})

test_that("add_missing_fields returns input unchanged when nothing is missing", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  expect_message(a <- add_missing_fields(DD.dict.A, DS.data.A))
  expect_identical(a, DD.dict.A)
})

test_that("add_missing_fields adds a missing UNITS column", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  DD <- DD.dict.A[, names(DD.dict.A) != "UNITS"]
  u <- suppressMessages(capture.output(add_missing_fields(DD, DS.data.A)))
  u <- add_missing_fields(DD, DS.data.A)
  expect_true(all(c("UNITS", "VALUES") %in% names(u)))
  expect_lt(which(names(u) == "UNITS"), which(names(u) == "VALUES"))
})

test_that("integer_check passes when no variable is listed as integer", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  DD <- DD.dict.A
  DD$TYPE <- "decimal"
  r <- integer_check(DD, DS.data.A, verbose = FALSE)
  expect_equal(r$Status, "Passed")
})

test_that("integer_check fails for a variable listed as integer but stored as text", {
  data(ExampleA, package = "dbGaPCheckup", envir = environment())
  DD <- DD.dict.A
  DD$TYPE[DD$VARNAME == "SEX"] <- "integer"
  DS <- DS.data.A
  DS$SEX <- as.character(DS$SEX)
  r <- integer_check(DD, DS, verbose = FALSE)
  expect_equal(r$Status, "Failed")
})

test_that("label_data handles string-encoded variables and blank column names", {
  data(ExampleR, package = "dbGaPCheckup", envir = environment())
  x <- label_data(DD.dict.R, DS.data.R, non.NA.missing.codes = c(-9999))
  expect_equal(unname(labelled::na_values(x$HX_DEPRESSION)), "-9999")
})