#' View and Convert Variable Types
#'
#' Shows variable types and optionally converts them.
#'
#' @param data A data frame.
#' @param convert Named list of conversions, e.g., list(col = "factor").
#'
#' @return The modified data frame invisibly.
#' @export
var_types <- function(data, convert = NULL) {

  type_summary <- sapply(data, function(x) class(x)[1])
  type_df <- data.frame(
    Variable = names(type_summary),
    Type = unname(type_summary),
    stringsAsFactors = FALSE
  )

  print(type_df)

  if (!is.null(convert)) {
    # Stop if not a list
    if (!is.list(convert)) {
      stop("convert must be a named list, e.g. convert = list(col = 'factor')")
    }

    # Stop if non-empty list but without names
    if (length(convert) > 0 && is.null(names(convert))) {
      stop("convert must be a named list, e.g. convert = list(col = 'factor')")
    }

    # Apply conversions
    for (col in names(convert)) {
      if (!col %in% names(data)) {
        warning(paste("Column", col, "not found, skipping."))
        next
      }

      new_type <- convert[[col]]

      data[[col]] <- switch(
        new_type,
        numeric   = as.numeric(data[[col]]),
        integer   = as.integer(data[[col]]),
        factor    = as.factor(data[[col]]),
        character = as.character(data[[col]]),
        logical   = as.logical(data[[col]]),
        stop(paste("Unsupported type:", new_type))
      )

      message(paste("Converted", col, "->", new_type))
    }
  }

  invisible(data)
}
