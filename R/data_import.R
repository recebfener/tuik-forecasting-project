# Data import using tuikr
library(tuikr)
library(dplyr)
library(readxl)
library(httr)

tables_9 <- statistical_tables("9")
url <- tables_9 %>%
  filter(node_type == "istab") %>%
  filter(grepl("onstruct", table_name, ignore.case = TRUE)) %>%
  pull(table_url) %>% first()

session <- httr::handle("https://veriportali.tuik.gov.tr")
GET("https://veriportali.tuik.gov.tr", handle = session)
tmp <- tempfile(fileext = ".xls")
GET(url, handle = session, write_disk(tmp, overwrite = TRUE),
    add_headers("User-Agent" = "Mozilla/5.0", "Referer" = "https://veriportali.tuik.gov.tr"))
veri_ham <- read_xls(tmp)

