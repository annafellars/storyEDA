library(testthat)
library(storyEDA)

test_that("var_types converts single column correctly", {
  df <- data.frame(x = 1:5, y = letters[1:5])

  df2 <- var_types(df, convert = list(x = "factor"))
  expect_true(is.factor(df2$x))
  expect_true(is.character(df2$y))

  df2 <- var_types(df, convert = list(y = "character"))
  expect_true(is.character(df2$y))
})

test_that("var_types converts multiple columns correctly", {
  df <- data.frame(a = 1:5, b = letters[1:5], c = c(TRUE, FALSE, TRUE, FALSE, TRUE))

  df2 <- var_types(df, convert = list(a = "factor", b = "character", c = "logical"))
  expect_true(is.factor(df2$a))
  expect_true(is.character(df2$b))
  expect_true(is.logical(df2$c))
})

test_that("var_types warns for non-existent columns", {
  df <- data.frame(x = 1:5)
  expect_warning(var_types(df, convert = list(y = "factor")), "Column y not found")
})

test_that("var_types errors for unsupported type", {
  df <- data.frame(x = 1:5)
  expect_error(var_types(df, convert = list(x = "complex")), "Unsupported type: complex")
})

test_that("var_types works with empty conversion list", {
  df <- data.frame(x = 1:5)
  df2 <- var_types(df, convert = list())
  expect_equal(df2, df)
})


