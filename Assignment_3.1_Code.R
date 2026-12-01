#3.1 Group Assignment

library(ggplot2)
library(dplyr)

View(diamonds)

diamond_stats <- diamonds %>%
  group_by(cut) %>%
  summarise(
    Count_x = sum(!is.na(x)),
    Min_x = min(x, na.rm = TRUE),
    Q1_x = quantile(x, 0.25, na.rm = TRUE),
    Median_x = median(x, na.rm = TRUE),
    Q3_x = quantile(x, 0.75, na.rm = TRUE),
    Max_x = max(x, na.rm = TRUE),
    MAD_x = mad(x, na.rm = TRUE),
    Mean_x = mean(x, na.rm = TRUE),
    SD_x = sd(x, na.rm = TRUE),
    Count_y = sum(!is.na(y)),
    Min_y = min(y, na.rm = TRUE),
    Q1_y = quantile(y, 0.25, na.rm = TRUE),
    Median_y = median(y, na.rm = TRUE),
    Q3_y = quantile(y, 0.75, na.rm = TRUE),
    Max_y = max(y, na.rm = TRUE),
    MAD_y = mad(y, na.rm = TRUE),
    Mean_y = mean(y, na.rm = TRUE),
    SD_y = sd(y, na.rm = TRUE),
    Count_z = sum(!is.na(z)),
    Min_z = min(z, na.rm = TRUE),
    Q1_z = quantile(z, 0.25, na.rm = TRUE),
    Median_z = median(z, na.rm = TRUE),
    Q3_z = quantile(z, 0.75, na.rm = TRUE),
    Max_z = max(z, na.rm = TRUE),
    MAD_z = mad(z, na.rm = TRUE),
    Mean_z = mean(z, na.rm = TRUE),
    SD_z = sd(z, na.rm = TRUE)
  )

View(diamond_stats)



library(ggplot2)
library(dplyr)

x_stats <- diamonds %>%
  group_by(cut) %>%
  summarise(
    Count = sum(!is.na(x)),
    Min = round(min(x, na.rm = TRUE), 2),
    Q1 = round(quantile(x, 0.25, na.rm = TRUE), 2),
    Median = round(median(x, na.rm = TRUE), 2),
    Q3 = round(quantile(x, 0.75, na.rm = TRUE), 2),
    Max = round(max(x, na.rm = TRUE), 2),
    MAD = round(mad(x, na.rm = TRUE), 2),
    Mean = round(mean(x, na.rm = TRUE), 2),
    SD = round(sd(x, na.rm = TRUE), 2)
  )

View(x_stats)

library(ggplot2)
library(dplyr)

View(diamonds)

diamond_stats <- diamonds %>%
  group_by(cut) %>%
  summarise(across(c(x, y, z), list(
    Count = ~sum(!is.na(.)),
    Min = ~min(., na.rm = T),
    Q1 = ~quantile(., 0.25, na.rm = T),
    Median = ~median(., na.rm = T),
    Q3 = ~quantile(., 0.75, na.rm = T),
    Max = ~max(., na.rm = T),
    MAD = ~mad(., na.rm = T),
    Mean = ~mean(., na.rm = T),
    SD = ~sd(., na.rm = T)
  ), .names = "{.fn}_{.col}"))

View(diamond_stats)




