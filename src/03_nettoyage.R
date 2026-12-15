library(lubridate)

loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

loto <- loto |> 
  mutate(
    jour_de_tirage = stringr::str_trim(jour_de_tirage)
  )

loto$jour_de_tirage

loto <- loto |> 
  select(
    -ends_with("_second_tirage"),
    -ends_with("_codes_gagnants"),
    -date_de_forclusion,
    -numero_7,
    -devise,
    -...50
  )

str(loto, width=90, strict.width="cut")

aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = "diffusion/projet/loto.csv",
  bucket = bucket,
  opts = list("region" = "")
)

library(tidyr)

numeros <- loto |>
  tidyr::pivot_longer(
    cols = starts_with("boule_"),
    values_to = "numero"
  ) |>
  group_by(numero) |>
  summarise(
    nombre_sorties = n(),
    derniere_sortie = max(date_de_tirage)
  )

numeros

numeros |>
  arrange(derniere_sortie)


