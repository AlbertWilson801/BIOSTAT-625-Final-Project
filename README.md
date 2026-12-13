# Drug Overdose Related Deaths Across the Midwest
## by Albert Wilson
<br><br>


# Project Overview
This Project focuses on Drug Overdose Related Deaths across the Midwest. 
Specifically, the goal of this project is to determine was to determine 
whether the average county-level number of drug overdose deaths differed 
significantly between the pre-pandemic period (2015-2019) and the 
pandemic-to-post-pandemic period (2020-2024).

<br><br>


# Research Question
Did the average county-level number of drug overdose deaths across counties in the 
Midwest differ significantly between the pre-pandemic period (2015-2019) and the 
pandemic-to-post-pandemic period (2020-2024)?

<br><br>


# Data Sources
Two county-level datasets representing the periods 2015-2019 and 2020-2024 were 
queried from the CDC Wonder database. The datasets were exported in CSV format
for analysis. The link to the database can be found here: https://wonder.cdc.gov/

<br><br>


# Methods
1. Data Cleaning
2. County Matching Using FIPS Codes
3. Descriptive Statistics
4. Data Visualizations (Box Plots)
5. Paired t-test

<br><br>

# Repository
The Repository contains the following files:
1. Drug Overdose Related Deaths in Midwest 2015-2019
2. Drug Overdose Related Deaths in Midwest 2020-2024
3. BIOSTAT 625 Final Project Final Code.R
4. Albert Wilson BIOSTAT 625 Final Project Report.Rmd
   

<br><br>

# How to Run The Analysis
The analysis was conducted in R using packages such as dplyr, readr, ggplot2, and tidyr.
The R Script contains data cleaning procedures, descriptive statistics, data visualizations
and paired t-test used to display the results.
<br><br>


# Key Findings
The analysis involved 585 matched Midwestern counties. After running the paired t.test() analysis function (t= 4.881, p = 1.362e^-6), 
it is concluded that the average county-level number of drug overdose deaths differed significantly during the pandemic-to-post-pandemic
period than the pre-pandemic period. 
