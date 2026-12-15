library(aws.s3)

# bucket_name <- "agbf"
bucket_name <- "s3://agbf/"
file_path <- "diffusion/input/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  opts = list("region" = ""), # !!!
  # locale = readr::locale(decimal_mark = ","),
)

str(loto_raw, width=90, strict.width="cut")
summary(loto_raw)
