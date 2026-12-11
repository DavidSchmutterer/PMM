library(tidyverse)
daten <- read_csv("data/femizide_taeter_nationalitaet_alter.csv")
tab_df <- daten |>
  pivot_wider(
    names_from  = altersgruppe,   
    values_from = anzahl
  )


# tab_mat <- tab_df |>
#  column_to_rownames("herkunft") |>   
# as.matrix()
tab <- tab_df |>
  column_to_rownames("herkunft") |>
  as.matrix()

tab
chisq.test(tab)
