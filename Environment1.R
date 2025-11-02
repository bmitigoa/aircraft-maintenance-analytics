# Principles of Data Science – R Demonstration Script
# Author: Baraka Mitigoa
# Purpose: Demonstrate core data science workflow in R

# 1. Load required libraries
library(tidyverse)    # for data manipulation and visualization
library(ggplot2)      # for plotting
library(readr)        # for reading CSV files
library(dplyr)        # for data wrangling
library(caret)        # for machine learning basics

# 2. Import dataset
# Example dataset from the book (replace with your own if required)
data <- read.csv("https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv")

# 3. Explore dataset
head(data)
summary(data)
str(data)

# 4. Data Cleaning Example
# Check for missing values
sum(is.na(data))

# Rename columns for convenience
colnames(data) <- c("Sepal_Length", "Sepal_Width", "Petal_Length", "Petal_Width", "Species")

# 5. Descriptive Statistics
mean(data$Sepal_Length)
sd(data$Sepal_Length)
aggregate(. ~ Species, data = data, FUN = mean)

# 6. Visualization
ggplot(data, aes(x = Sepal_Length, y = Petal_Length, color = Species)) +
  geom_point(size = 3) +
  labs(title = "Sepal vs Petal Length by Species",
       x = "Sepal Length (cm)",
       y = "Petal Length (cm)") +
  theme_minimal()

# 7. Simple Machine Learning Model
set.seed(123)
train_index <- createDataPartition(data$Species, p = 0.7, list = FALSE)
train_data <- data[train_index, ]
test_data <- data[-train_index, ]

# Train a simple decision tree model
model <- train(Species ~ ., data = train_data, method = "rpart")
predictions <- predict(model, test_data)

# Evaluate model accuracy
confusionMatrix(predictions, test_data$Species)

# 8. Save cleaned dataset and results
write.csv(data, "cleaned_data.csv", row.names = FALSE)
saveRDS(model, "iris_model.rds")

# End of script
