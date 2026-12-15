str(loto, width=90, strict.width="cut")
summary(loto)


loto |> 
  summarize(
    mean(rapport_du_rang1),
    min(rapport_du_rang1),
    max(rapport_du_rang1),
  )

loto |> summarize(mean(nombre_de_gagnant_au_rang1 > 0))

loto$nombre_de_gagnant_au_rang9 
loto$nombre_de_gagnant_au_rang9 / 0.0925

loto <- loto |> 
  mutate(
    nb_grilles_estime = nombre_de_gagnant_au_rang9 / 0.0925
  )

loto |> 
  group_by(jour_de_tirage) |> 
  summarise(mean(nb_grilles_estime))

library(ggplot2)

loto |>
  mutate(
    moyenne_numeros = rowMeans(across(starts_with("boule_")))
  ) |>
  ggplot(aes(x = moyenne_numeros)) +
  geom_histogram(
    bins = 50,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution de la moyenne des cinq numéros tirés",
    x = "Moyenne des cinq numéros",
    y = "Nombre de tirages"
  ) +
  theme_minimal()
