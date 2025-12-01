library(testthat)
library(storyEDA)

# Sample datasets for testing
data("mtcars")
data("iris")

test_that("eda_summary returns a list with Numeric and Factors", {
  result <- eda_summary(mtcars, plots = FALSE)
  expect_type(result, "list")
  expect_true(all(c("Numeric", "Factors") %in% names(result)))
})


test_that("Factor summary returns correct levels", {
  result <- eda_summary(iris, plots = FALSE)
  factor_res <- result$Factors
  expect_true("Species" %in% names(factor_res))
  expect_equal(names(factor_res$Species), levels(iris$Species))
})

test_that("Handles empty numeric or factor columns", {
  df <- data.frame(a = letters[1:5], b = letters[1:5])
  result <- eda_summary(df, plots = FALSE)
  expect_true(nrow(result$Numeric) == 0)
  expect_true(length(result$Factors) == 2)
})

test_that("Response variable works with numeric response", {
  result <- eda_summary(mtcars, response = "mpg", plots = FALSE)
  expect_true("Numeric" %in% names(result))
})

test_that("Response variable works with factor response", {
  iris$Species <- as.factor(iris$Species)
  result <- eda_summary(iris, response = "Species", plots = FALSE)
  expect_true("Factors" %in% names(result))
})

test_that("Custom color palettes work", {
  result <- eda_summary(mtcars, plots = FALSE, color = "red")
  expect_true("Numeric" %in% names(result))
})

