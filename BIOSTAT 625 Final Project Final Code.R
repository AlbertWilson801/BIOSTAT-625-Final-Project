library(dplyr)
#library(readxl)
library(readr)
install.packages("ggplot2")

#File Path from my computer
data_2015_2019<-read_csv("C:/Users/bertw/OneDrive/Desktop/BIOSTAT 625 Computing With Big Data/BIOSTAT 625 Final Project_Albert Wilson/BIOSTAT-625-Final-Project/Drug Overdose Related Deaths in Midwest 2015-2019.csv")
data_2020_2024 <- read_csv("C:/Users/bertw/OneDrive/Desktop/BIOSTAT 625 Computing With Big Data/BIOSTAT 625 Final Project_Albert Wilson/BIOSTAT-625-Final-Project/Drug Overdose Related Deaths in Midwest 2020-2024.csv")

#For anyone else to view 
data_2015_2019<-read_csv("Drug Overdose Related Deaths in Midwest 2015-2019.csv") 
data_2020_2024<-read_csv("Drug Overdose Related Deaths in Midwest 2020-2024.csv")
View(data_2015_2019)
View(data_2020_2024)

#Descriptive Statistics

summary(data_2015_2019$Deaths)
summary(data_2020_2024$Deaths)

data_2015_2019$Deaths <- as.numeric(data_2015_2019$Deaths)

data_2020_2024$Deaths <- as.numeric(data_2020_2024$Deaths)



summary(data_2015_2019$Deaths)
summary(data_2020_2024$Deaths)

sum(data_2015_2019$Deaths)
sum(data_2020_2024$Deaths)

#Tables For Data
#2015-2019 (Pre-Covid/Pre-Pandemic)
top10_2015_2019<- data_2015_2019 %>%
  filter(!is.na(`County Code`))%>%
  arrange(desc(Deaths))%>%
  select(County, State, Deaths, `Crude Rate`)%>%
  slice_head(n = 10)
top10_2015_2019

mean(data_2015_2019$Deaths, na.rm = TRUE)
sd(data_2015_2019$Deaths, na.rm = TRUE)
sum(!is.na(data_2015_2019$Deaths))

#2020-2024 (Pandemic-to-Post-Pandemic Era)
top10_2020_2024<- data_2020_2024 %>%
  filter(!is.na(`County Code`))%>%
  arrange(desc(Deaths))%>%
  select(County, State, Deaths, `Crude Rate`)%>%
  slice_head(n = 10)
top10_2020_2024

mean(data_2020_2024$Deaths, na.rm = TRUE)
sd(data_2020_2024$Deaths, na.rm = TRUE)
sum(!is.na(data_2020_2024$Deaths))

#Data Cleaning(Organizing by State, County, State code, County Code, and Deaths)
#Deleting Duplicates and Missing Data
#FIPS = Federal Information Processing Standards. This was used because some states had the same county names.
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


sum(is.na(data_2015_2019$`State Code`))
sum(is.na(data_2015_2019$`County Code`))

sum(is.na(data_2020_2024$`State Code`))
sum(is.na(data_2020_2024$`County Code`))

sum(is.na(data_2015_2019$FIPS))
sum(is.na(data_2020_2024$FIPS))


sum(grepl("NA", data_2015_2019$FIPS))
sum(grepl("NA", data_2020_2024$FIPS))


data_2015_2019[
  grepl("NA", data_2015_2019$FIPS),
  c("State", "County", "State Code", "County Code", "Deaths")
]

data_2020_2024[
  grepl("NA", data_2020_2024$FIPS),
  c("State", "County", "State Code", "County Code", "Deaths")
]

data_2015_2019 <- data_2015_2019[
  !grepl("NA", data_2015_2019$FIPS), ]

data_2020_2024 <- data_2020_2024[
  !grepl("NA", data_2020_2024$FIPS), ]

sum(grepl("NA", data_2015_2019$FIPS))
sum(grepl("NA", data_2020_2024$FIPS))

sum(duplicated(data_2015_2019$FIPS))
sum(duplicated(data_2020_2024$FIPS))

nrow(data_2015_2019)
nrow(data_2020_2024)

data1 <- data_2015_2019[!duplicated(data_2015_2019$FIPS), ]
data2 <- data_2020_2024[!duplicated(data_2020_2024$FIPS), ]

# Matching counties
matched_data <- merge(
  data1[, c("FIPS", "Deaths")],
  data2[, c("FIPS", "Deaths")],
  by = "FIPS",
  suffixes = c("_2015_2019", "_2020_2024")
)

nrow(matched_data)

unmatched_2015_2019<- data1[!data1$FIPS %in% data2$FIPS, 
                            c("FIPS", "State", "County")]

unmatched_2020_2024<- data2[!data2$FIPS %in% data1$FIPS, 
                            c("FIPS", "State", "County")]

nrow(unmatched_2015_2019)
nrow(unmatched_2020_2024)

print(unmatched_2015_2019, n = Inf)
print(unmatched_2020_2024, n = Inf)


colSums(is.na(matched_data))

#nrow(matched_data)
#head(matched_data)
#str(matched_data)

#Mean Differences

matched_data$Change_in_OD_Deaths<- 
  matched_data$Deaths_2020_2024 -matched_data$Deaths_2015_2019

mean(matched_data$Change_in_OD_Deaths)
sd(matched_data$Change_in_OD_Deaths)
length(matched_data$Change_in_OD_Deaths)

matched_data$Percent_Change_in_OD_Deaths<- (
  matched_data$Change_in_OD_Deaths / matched_data$Deaths_2015_2019
) * 100
head(matched_data)
summary(matched_data$Change_in_OD_Deaths)
summary(matched_data$Percent_Change_in_OD_Deaths)

#Creating a box and whisker plot. The box and whisker plot will look compressed due to heavy outliers
#install.packages("ggplot2")

library(ggplot2)
library(tidyr)
plot<- pivot_longer(
  matched_data,
  cols = c(Deaths_2015_2019, Deaths_2020_2024),
  names_to = "Period",
  values_to = "Deaths"
)

quantile(
  plot$Deaths,
  probs = c(0.50, 0.75, 0.90, 0.95, 0.99),
  na.rm = TRUE
)

ggplot(plot, aes(x = Period, y = Deaths)) + 
  geom_boxplot() + 
  labs(
    title = "County-Level Drug Overdose Deaths",
    x = "Periods (Pre Pandemic Vs. Pandemic-to-Post-Pandemic)",
    y = "Number of Drug Overdose Deaths"
  ) +
  scale_x_discrete(
    labels = c(
      Deaths_2015_2019 = "Pre-Covid (2015-2019)",
      Deaths_2020_2024 = "Pandemic-to-Post-Pandemic (2020 - 2024)"
    )
  ) + 
  
  theme_minimal()

sum(duplicated(matched_data$FIPS))
length(unique(matched_data$FIPS))

# Remove missing death counts
matched_data <- na.omit(matched_data)

#Hypothesis Testing. Paired t-test
t.test(
  matched_data$Deaths_2020_2024,
  matched_data$Deaths_2015_2019,
  paired = TRUE
)

