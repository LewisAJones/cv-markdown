# Build index.html and cv.pdf from README.md.
# Requires the pagedown and rmarkdown packages, Pandoc, and Google Chrome/Chromium.

# Convert the Markdown CV to an HTML fragment at build time (no client-side JS)
body <- tempfile(fileext = ".html")
rmarkdown::pandoc_convert(
  input = normalizePath("README.md"),
  to = "html5",
  from = "gfm",
  output = body
)

# Wrap the fragment in the page template
writeLines(
  c(readLines("style.html", encoding = "UTF-8"),
    readLines(body, encoding = "UTF-8"),
    "</body>",
    "</html>"),
  con = "index.html",
  useBytes = TRUE
)

# Print the page to PDF (page size, margins and footer are set by the @page CSS rules)
pagedown::chrome_print(input = "index.html", output = "cv.pdf", wait = 3)
