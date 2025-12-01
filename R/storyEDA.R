




# Taylor Swift color options for fun :)
ts_palettes <- list(
  debut = c("#34f3ff", "#00a3ad", "#6aebb4", "#97e9c1", "#c6e597"),
  fearless = c("#593c02", "#7f6000", "#ba9d45", "#ffe599", "#fff2cc"),
  speaknow = c("#4a2764","#632e6d", "#923c81", "#db7ca5", "#e2b7ce"),
  red = c("#bca38d", "#9e7c60", "#954d25", "#951e1a", "#48462f"),
  reputation = c("#000000", "#222222", "#404040", "#727272","#eeeeee"),
  `1989`     = c("#dad5c9", "#cbcfd2", "#b5c7d6", "#88afcd", "#6fa8dc"),
  lover      = c("#fff0c0", "#FF6FAF", "#FFC8E6", "#c7b6e2", "#fdd2c5"),
  folklore   = c("#A89F91", "#D6D2C4", "#7C7264", "#C2BEB4", "#747474"),
  evermore = c("#342a2e", "#653f2a", "#ba653b", "#51201b", "#625d52"),
  midnights = c("#b8acd1", "#e2d5f1", "#c9e8fd", "#526d85", "#4e4466"),
  TTPD = c("#edebe7", "#7a7975", "#a79e8f", "#2f2a24", "#26211d"),
  TLOASG = c("#e46c32", "#5eb298", "#ff8d00", "#b24342", "#5f4256")


)

#' EDA Summary with Plots
#'
#' Summarizes numeric and factor variables and optionally plots them.
#'
#' @param data A data frame.
#' @param response (Optional) Name of the response variable as string.
#' @param plots Logical, whether to display plots. Default is TRUE.
#' @param color Either a single color or a Taylor Swift palette name from `ts_palettes`.
#'
#' @importFrom graphics barplot boxplot hist par
#' @importFrom stats cor heatmap median sd
#'
#' @return A list with numeric and factor summaries.
#' @export
eda_summary <- function(data, response = NULL, plots = TRUE, color = "gray") {

  # ---- Identify variable types ----
  numeric_cols <- names(data)[sapply(data, is.numeric)]
  factor_cols  <- names(data)[sapply(data, function(x) is.factor(x) || is.character(x))]

  # ---- Numeric Summary ----
  numeric_summary <- data.frame()
  if (length(numeric_cols) > 0) {
    numeric_summary <- data.frame(
  Mean   = sapply(data[numeric_cols], mean, na.rm = TRUE),
  Median = sapply(data[numeric_cols], median, na.rm = TRUE),
  SD     = sapply(data[numeric_cols], sd, na.rm = TRUE),
  Min    = sapply(data[numeric_cols], min, na.rm = TRUE),
  Max    = sapply(data[numeric_cols], max, na.rm = TRUE),
  NAs    = sapply(data[numeric_cols], function(x) sum(is.na(x)))
)
rownames(numeric_summary) <- numeric_cols
  }

  # ---- Factor Summary ----
  factor_summary <- list()
  if (length(factor_cols) > 0) {
    factor_summary <- lapply(data[factor_cols], summary)
  }

  # ---- Handle color palette ----
  if (length(color) == 1 && color %in% names(ts_palettes)) {
    color <- ts_palettes[[color]]
  }

  # ---- Plotting ----
  if (plots) {

    # ------------------- NUMERIC PLOTS -------------------
    n_plots <- length(numeric_cols)
    if (n_plots > 0) {

      # Correlation heatmap only if > 1 numeric variable
      if (n_plots > 1) {
        cor_matrix <- cor(data[numeric_cols], use = "pairwise.complete.obs")
        heatmap(cor_matrix, Colv = NA, Rowv = NA,
                main = "Correlation Heatmap", scale = "none")
      }

      # Set safe layout
      n_rows <- min(ceiling(n_plots / 3), 2)
      n_cols <- min(n_plots, 3)
      par(mfrow = c(n_rows, n_cols))

      # Histograms
      for (i in seq_len(n_plots)) {
        hist(data[[numeric_cols[i]]],
             main = paste("Histogram of", numeric_cols[i]),
             xlab = numeric_cols[i],
             col = color[(i - 1) %% length(color) + 1],
             border = "black")
      }

      par(mfrow = c(1, 1))
    }

    # ------------------- FACTOR PLOTS -------------------
    n_plots <- length(factor_cols)
    if (n_plots > 0) {

      n_rows <- min(ceiling(n_plots / 3), 2)
      n_cols <- min(n_plots, 3)
      par(mfrow = c(n_rows, n_cols))

      for (i in seq_len(n_plots)) {
        barplot(table(data[[factor_cols[i]]]),
                main = paste("Barplot of", factor_cols[i]),
                xlab = factor_cols[i], ylab = "Count",
                col = color[(i - 1) %% length(color) + 1])
      }

      par(mfrow = c(1, 1))
    }
  }

  # ------------------ RESPONSE vs. PREDICTORS -------------------
  if (!is.null(response) && response %in% names(data)) {

    predictors <- setdiff(names(data), response)
    n_plots <- length(predictors)

    if (n_plots > 0) {
      n_rows <- min(ceiling(n_plots / 3), 2)
      n_cols <- min(n_plots, 3)
      par(mfrow = c(n_rows, n_cols))

      for (i in seq_len(n_plots)) {
        colname <- predictors[i]

        # numeric response
        if (is.numeric(data[[response]])) {
          if (is.numeric(data[[colname]])) {
            plot(data[[colname]], data[[response]],
                 main = paste(colname, "vs", response),
                 xlab = colname, ylab = response,
                 col = color[(i - 1) %% length(color) + 1])
          } else {
            boxplot(data[[response]] ~ data[[colname]],
                    main = paste(response, "by", colname),
                    xlab = colname, ylab = response,
                    col = color[(i - 1) %% length(color) + 1])
          }

          # factor response
        } else {
          if (is.numeric(data[[colname]])) {
            boxplot(data[[colname]] ~ data[[response]],
                    main = paste(colname, "by", response),
                    xlab = response, ylab = colname,
                    col = color[(i - 1) %% length(color) + 1])
          } else {
            barplot(table(data[[response]], data[[colname]]),
                    main = paste(response, "vs", colname),
                    col = color[(i - 1) %% length(color) + 1])
          }
        }
      }
      par(mfrow = c(1, 1))
    }
  }

  # ---- Return summaries ----
  return(list(
    Numeric = numeric_summary,
    Factors = factor_summary
  ))
}




