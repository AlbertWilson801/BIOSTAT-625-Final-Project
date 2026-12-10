library(dplyr)
library(readxl)
library(readr)

data_2015_2019<-read_csv("C:/Users/bertw/OneDrive/Desktop/BIOSTAT 625 Computing With Big Data/BIOSTAT 625 Final Project_Albert Wilson/BIOSTAT-625-Final-Project/Drug Overdose Related Deaths in Midwest 2015-2019.csv")
data_2020_2024 <- read_csv("C:/Users/bertw/OneDrive/Desktop/BIOSTAT 625 Computing With Big Data/BIOSTAT 625 Final Project_Albert Wilson/BIOSTAT-625-Final-Project/Drug Overdose Related Deaths in Midwest 2020-2024.csv")

summary(data_2015_2019$Deaths)
summary(data_2020_2024$Deaths)

data_2015_2019$Deaths <- as.numeric(data_2015_2019$Deaths)

data_2020_2024$Deaths <- as.numeric(data_2020_2024$Deaths)

min(data_2015_2019$Deaths, na.rm = TRUE)
max(data_2015_2019$Deaths, na.rm = TRUE)

min(data_2020_2024$Deaths, na.rm = TRUE)
max(data_2020_2024$Deaths, na.rm = TRUE)

summary(data_2015_2019$Deaths)
summary(data_2020_2024$Deaths)
sum(is.na(data_2015_2019$Deaths))
sum(is.na(data_2020_2024$Deaths))

#Tables
#2015-2019 (Pre-Covid)
top10_2015_2019<- data_2015_2019 %>%
  arrange(desc(Deaths))%>%
  select(County, State, Deaths, `Crude Rate`)%>%
  slice_head(n = 10)
top10_2015_2019

mean(data_2015_2019$Deaths, na.rm = TRUE)
sd(data_2015_2019$Deaths, na.rm = TRUE)
sum(!is.na(data_2015_2019$Deaths))

#2020-2024 (Post-Covid)
top10_2020_2024<- data_2020_2024 %>%
  arrange(desc(Deaths))%>%
  select(County, State, Deaths, `Crude Rate`)%>%
  slice_head(n = 10)
top10_2020_2024

mean(data_2020_2024$Deaths, na.rm = TRUE)
sd(data_2020_2024$Deaths, na.rm = TRUE)
sum(!is.na(data_2020_2024$Deaths))



data_2015_2019$FIPS <- paste(
  data_2015_2019$`State Code`,
  data_2015_2019$`County Code`,
  sep = "-"
)

data_2020_2024$FIPS <- paste(
  data_2020_2024$`State Code`,
  data_2020_2024$`County Code`,
  sep = "-"
)



data_2015_2019[
  is.na(data_2015_2019$`State Code`) |
    is.na(data_2015_2019$`County Code`),
  c("State", "County", "State Code", "County Code", "Deaths", "Notes")
]

data_2020_2024[
  is.na(data_2020_2024$`State Code`) |
    is.na(data_2020_2024$`County Code`),
  c("State", "County", "State Code", "County Code", "Deaths", "Notes")
]

head(data_2015_2019[, c(
  "State", "County", "State Code", "County Code", "Deaths"
)], 15)

head(data_2020_2024[, c(
  "State", "County", "State Code", "County Code", "Deaths"
)], 15)



data1 <- data_2015_2019[!duplicated(data_2015_2019$FIPS), ]
data2 <- data_2020_2024[!duplicated(data_2020_2024$FIPS), ]

# Match counties
matched_data <- merge(
  data1[, c("FIPS", "Deaths")],
  data2[, c("FIPS", "Deaths")],
  by = "FIPS",
  suffixes = c("_2015_2019", "_2020_2024")
)

# Remove missing death counts
matched_data <- na.omit(matched_data)

t.test(
  matched_data$Deaths_2020_2024,
  matched_data$Deaths_2015_2019,
  paired = TRUE
)

nrow(matched_data)

sum(!is.na(matched_data$Deaths_2015_2019))

sum(!is.na(matched_data$Deaths_2020_2024))

head(matched_data)



# Remove rows without county identifiers
data1 <- data_2015_2019[
  !is.na(data_2015_2019$`County Code`), ]

data2 <- data_2020_2024[
  !is.na(data_2020_2024$`County Code`), ]

# Retain one record per county
data1 <- data1[!duplicated(data1$`County Code`), ]
data2 <- data2[!duplicated(data2$`County Code`), ]

# Match counties using County Code
matched_data <- merge(
  data1[, c("County Code", "Deaths")],
  data2[, c("County Code", "Deaths")],
  by = "County Code",
  suffixes = c("_2015_2019", "_2020_2024")
)

# Retain complete pairs
matched_data <- matched_data[
  complete.cases(matched_data), ]

# Check sample size
nrow(matched_data)

# Paired t-test
t.test(
  matched_data$Deaths_2020_2024,
  matched_data$Deaths_2015_2019,
  paired = TRUE
)


