install.packages(c("haven", "dplyr", "tidyr", "ggplot2"))
library(haven)
library(dplyr)
library(tidyr)
library(ggplot2)

d <- read.csv("nl.csv") |>
  zap_labels() |>                                  
  filter(S003 == 528) |>
  mutate(across(everything(), ~ ifelse(.x < 0, NA, .x)))   
d <- d |> mutate(
  year     = c(1981, 1990, 1999, 2008, 2017)[S002EVS], 
  cohort   = floor(X002 / 10) * 10,                     
  believe  = as.numeric(F063 >= 6),                     
  belong   = as.numeric(F024 == 1),                     
  practice = as.numeric(F028 <= 3)                      
) |> filter(!is.na(cohort))
long <- d |>
  group_by(cohort, year) |>
  summarise(n = n(), across(c(believe, belong, practice), ~ weighted.mean(.x, pwght, na.rm = TRUE)),
            .groups = "drop") |>
  filter(n >= 30) |>                                    # drop very small cells
  pivot_longer(c(believe, belong, practice), names_to = "dim", values_to = "share")
ggplot(long, aes(year, share, colour = factor(cohort))) +
  geom_line() + geom_point() + facet_wrap(~ dim) + labs(colour = "Cohort")
pred <- function(data, yr)
  data |> group_by(dim, cohort) |> filter(n() >= 3) |>        # need >= 3 waves for an interval
  group_modify(~ data.frame(year = yr, predict(lm(share ~ year, .x), data.frame(year = yr),
                                               interval = "prediction"))) |>
  ungroup() |> mutate(across(c(fit, lwr, upr), ~ pmin(pmax(.x, 0), 1)))   # keep within 0-1

f <- pred(long, 2036) |> filter(cohort >= 1950)               # only cohorts still alive in 2036
print(f)

last_plot() + geom_pointrange(data = f, aes(y = fit, ymin = lwr, ymax = upr), shape = 17)

