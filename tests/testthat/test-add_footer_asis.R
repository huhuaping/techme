test_that("add_footer_asis separates note and source without \\newline blank line", {
  out <- paste(capture.output(add_footer_asis("note text", "source text")), collapse = "\n")

  expect_false(grepl("\\\\newline", out))
  expect_identical(
    out,
    "**\u6ce8**\uff1anote text\n\n**\u8d44\u6599\u6765\u6e90**\uff1asource text"
  )
})

test_that("add_footer_asis omits empty or NULL note/source without trailing breaks", {
  only_note <- paste(capture.output(add_footer_asis("note only", NULL)), collapse = "\n")
  expect_identical(only_note, "**\u6ce8**\uff1anote only")

  only_note_blank <- paste(capture.output(add_footer_asis("note only", "   ")), collapse = "\n")
  expect_identical(only_note_blank, "**\u6ce8**\uff1anote only")

  only_source <- paste(capture.output(add_footer_asis(NULL, "source only")), collapse = "\n")
  expect_identical(only_source, "**\u8d44\u6599\u6765\u6e90**\uff1asource only")

  both_empty <- capture.output(res <- add_footer_asis("", NA_character_))
  expect_length(both_empty, 0L)
  expect_null(res)
})

test_that("add_footer_asis supports custom pre_note, sep, and vector/NA inputs", {
  out_custom <- paste(
    capture.output(add_footer_asis(c("a", NA_character_, "b"), "src", pre_note = "\u8bf4\u660e", sep = "\\\n")),
    collapse = "\n"
  )
  expect_identical(
    out_custom,
    "**\u8bf4\u660e**\uff1aab\\\n**\u8d44\u6599\u6765\u6e90**\uff1asrc"
  )
})
