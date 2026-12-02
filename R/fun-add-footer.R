#' Add success footer information item to item for the figure or table
#'
#' This function should be in the code chunk (always follow the code of plot or kable)
#'   and without setting "result= 'asis'".
#'
#' @param text character, information text.
#' @param type character, is one of c('note', 'source') and default 'note'
#'
#' @return invisible
#' @export add_footer_pure
#'
#' @examples
#' cap_note <- "This is a note, ba la ba la"
#' cap_source <- "source from yearbook 2021"
#' \dontrun{
#'  add_footer_pure(cap_note)
#'  cat("\n")
#'  add_footer_pure(cap_source, type = "source")
#' }
#'
add_footer_pure <- function(text, type = "note") {
  has_txt <- function(x) {
    !is.null(x) && length(x) >= 1L &&
      nzchar(trimws(paste(as.character(x), collapse = "")))
  }
  if (type == "note" & has_txt(text)) cat(paste0("**", "\u6ce8", "**\uff1a", text), sep = "")
  if (type == "note" & !has_txt(text)) stop("You should set the 'source' at least!")
  if (type == "source" & has_txt(text)) cat(paste0("**", "\u8d44\u6599\u6765\u6e90", "**\uff1a", text), sep = "")
  if (type == "source" & !has_txt(text)) stop("You should set the 'source' at least!")
}

#' Add success footer information as whole part for the figure or table
#'
#' This function should be in the dependent code chunk (outside the code chunk of plot or kable)
#'   and must set the chunk options "result= 'asis'".
#'
#' @param note character, note text for figure or table.
#'   Empty string, `NA`, or `NULL` omits the note paragraph.
#' @param source character, source text for figure or table.
#'   Empty string, `NA`, or `NULL` omits the source paragraph.
#' @param pre_note character, prefix for note with default value.
#' @param sep character, separator inserted between `note` and `source` when
#'   both are non-empty. Defaults to two newlines (two Markdown paragraphs),
#'   avoiding an extra blank paragraph in docx output.
#'
#' @return invisible character string of the formatted footer (or `NULL` when
#'   both `note` and `source` are empty).
#' @export add_footer_asis
#'
#' @examples
#'
#' cap_note <- "This is a note, ba la ba la"
#' cap_source <- "source from yearbook 2021"
#' \dontrun{
#'  add_footer_asis(cap_note, cap_source)
#' }
#'
add_footer_asis <- function(note = NULL,
                            source = NULL,
                            pre_note = "\u6ce8",
                            sep = "\n\n") {
  # Collapse non-NA elements so vector or NA inputs degrade cleanly
  as_text <- function(x) {
    if (is.null(x) || length(x) == 0L) {
      return("")
    }
    vals <- as.character(x)
    vals <- vals[!is.na(vals)]
    if (length(vals) == 0L) {
      return("")
    }
    paste(vals, collapse = "")
  }
  has_txt <- function(x) nzchar(trimws(x))

  note_txt <- as_text(note)
  source_txt <- as_text(source)

  parts <- character(0)
  if (has_txt(note_txt)) {
    parts <- c(parts, paste0("**", pre_note, "**\uff1a", note_txt))
  }
  if (has_txt(source_txt)) {
    parts <- c(parts, paste0("**\u8d44\u6599\u6765\u6e90**\uff1a", source_txt))
  }

  if (length(parts) == 0L) {
    return(invisible(NULL))
  }

  out <- paste(parts, collapse = sep)
  cat(out, sep = "\n")
  invisible(out)
}
