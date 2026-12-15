library(aws.s3)

bucket_name <- "agbf"
file_path <- "diffusion/input/loto_201911.csv"

communes <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  # locale = readr::locale(decimal_mark = ","),
)