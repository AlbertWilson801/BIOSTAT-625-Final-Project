install.packages("dplyr")
library(dplyr)
install.packages("ggplot2")
library(ggplot2)







min(Drug_Overdose_Related_Deaths_in_Midwest_2015_2019$Deaths, na.rm = TRUE)
max(Drug_Overdose_Related_Deaths_in_Midwest_2015_2019$Deaths, na.rm = TRUE)

summary(Drug_Overdose_Related_Deaths_in_Midwest_2015_2019$Deaths)
str(Drug_Overdose_Related_Deaths_in_Midwest_2015_2019$Deaths)

names(Drug_Overdose_Related_Deaths_in_Midwest_2015_2019)

top_counties_15_19 <- Drug_Overdose_Related_Deaths_in_Midwest_2015_2019 %>%
  select(County, State, Deaths, `Crude Rate`) %>%
  arrange(desc(Deaths)) %>%
  slice_head(n = 10) %>%
  mutate(Rank = row_number()) %>%
  select(Rank, County, State, Deaths, `Crude Rate`)
top_counties_15_19

head(Drug_Overdose_Related_Deaths_in_Midwest_2015_2019, 20)
names(Drug_Overdose_Related_Deaths_in_Midwest_2015_2019)

Drug_Overdose_Related_Deaths_in_Midwest_2015_2019 %>%
  filter(is.na(County))%>%
  arrange(desc(Deaths)) %>%
  select(County, State, Deaths, `Crude Rate`) %>%
  head(15)