# Getting and Cleaning Data - Course Project

## Project Overview

This project is part of the Coursera course
"Getting and Cleaning Data".

The objective is to demonstrate the ability to collect,
process, and clean a dataset to produce tidy data
suitable for further analysis.

## Dataset

The project uses the Human Activity Recognition
Using Smartphones Dataset (UCI HAR).

The data were collected from 30 volunteers performing
six activities while wearing a Samsung Galaxy S II
smartphone.

The original dataset contains 10,299 observations
and 561 measurement variables.

## Repository Files

### run_analysis.R

R script that performs all data processing steps.

### tidy_data.txt

Final tidy dataset containing 180 observations
and 68 variables.

### CodeBook.md

Describes the dataset, variables, measurement units,
and transformations performed.

### README.md

Explains the project structure and how to reproduce
the analysis.

## Data Processing Steps

The run_analysis.R script performs the following steps:

1. Reads the training and test datasets.
2. Merges training and test data.
3. Extracts measurements containing mean() and std().
4. Replaces activity codes with descriptive names.
5. Assigns descriptive variable names.
6. Calculates the average of each measurement
   for every subject and activity.
7. Exports the final tidy dataset.

## How to Run the Analysis

1. Download the original UCI HAR Dataset.
2. Extract the dataset into the working directory.
3. Ensure the folder is named "UCI HAR Dataset".
4. Open R or RStudio.
5. Set the working directory to the project folder.
6. Execute:

   source("run_analysis.R")

The script generates the file:

tidy_data.txt

## Output

The final dataset contains:

- 180 rows
- 68 columns
- 30 subjects
- 6 activities
- 66 averaged measurement variables

Each row represents one subject-activity combination.

## Original Data Source

Human Activity Recognition Using Smartphones Dataset

UCI Machine Learning Repository

https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones