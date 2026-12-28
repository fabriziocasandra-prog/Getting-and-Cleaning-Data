# CodeBook - Getting and Cleaning Data

## 1. Dataset Description

The dataset used in this project is the Human Activity
Recognition Using Smartphones Dataset (UCI HAR).

The original data were collected from 30 volunteers
performing six different activities while wearing
a Samsung Galaxy S II smartphone.

The smartphone accelerometer and gyroscope recorded
movement information.

## 2. Original Data

The original dataset contains:

- 30 subjects
- 6 activities
- 10,299 observations
- 561 measurement variables

The data were divided into training and test datasets.

## 3. Data Processing

The following transformations were performed:

1. Merged training and test datasets.
2. Extracted measurements containing mean() and std().
3. Replaced activity codes with descriptive activity names.
4. Assigned descriptive names to measurement variables.
5. Calculated the average of each measurement for each
   subject and activity.

## 4. Activity Labels

1 - WALKING

2 - WALKING_UPSTAIRS

3 - WALKING_DOWNSTAIRS

4 - SITTING

5 - STANDING

6 - LAYING

## 5. Variables

### subject

Identifier of the participant.

Values: integers from 1 to 30.

Unit: none.

### activity

Type of activity performed by the participant.

Values:

- WALKING
- WALKING_UPSTAIRS
- WALKING_DOWNSTAIRS
- SITTING
- STANDING
- LAYING

Unit: none.

### Measurement Variables

The dataset contains 66 measurement variables
representing mean and standard deviation features.

Examples:

- TimeBodyAccelerationMeanX
- TimeBodyAccelerationMeanY
- TimeBodyAccelerationMeanZ
- TimeBodyAccelerationStandardDeviationX
- TimeBodyAccelerationStandardDeviationY
- TimeBodyAccelerationStandardDeviationZ

The measurement variables are normalized
and dimensionless.

The final values represent the average of each
measurement for every subject and activity.

## 6. Final Dataset

The final tidy dataset contains:

- 180 observations
- 68 variables

Each row represents one unique combination
of subject and activity.

The dataset is stored in:

tidy_data.txt

## 7. Data Source

Human Activity Recognition Using Smartphones Dataset.

UCI Machine Learning Repository.

Original dataset documentation:

README.txt

features_info.txt


## 8. Complete Variable Dictionary

| Variable | Type | Unit |
|---|---|---|
| subject | Integer | None |
| activity | Character | None |
| TimeBodyAccelerationMeanX | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationMeanY | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationMeanZ | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationStandardDeviationX | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationStandardDeviationY | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationStandardDeviationZ | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationMeanX | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationMeanY | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationMeanZ | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationStandardDeviationX | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationStandardDeviationY | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationStandardDeviationZ | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkMeanX | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkMeanY | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkMeanZ | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkStandardDeviationX | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkStandardDeviationY | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkStandardDeviationZ | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeMeanX | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeMeanY | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeMeanZ | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeStandardDeviationX | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeStandardDeviationY | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeStandardDeviationZ | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkMeanX | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkMeanY | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkMeanZ | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkStandardDeviationX | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkStandardDeviationY | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkStandardDeviationZ | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationMagnitudeMean | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationMagnitudeMean | Numeric | Normalized, dimensionless |
| TimeGravityAccelerationMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkMagnitudeMean | Numeric | Normalized, dimensionless |
| TimeBodyAccelerationJerkMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeMagnitudeMean | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkMagnitudeMean | Numeric | Normalized, dimensionless |
| TimeBodyGyroscopeJerkMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationMeanX | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationMeanY | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationMeanZ | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationStandardDeviationX | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationStandardDeviationY | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationStandardDeviationZ | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkMeanX | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkMeanY | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkMeanZ | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkStandardDeviationX | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkStandardDeviationY | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkStandardDeviationZ | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeMeanX | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeMeanY | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeMeanZ | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeStandardDeviationX | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeStandardDeviationY | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeStandardDeviationZ | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationMagnitudeMean | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkMagnitudeMean | Numeric | Normalized, dimensionless |
| FrequencyBodyAccelerationJerkMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeMagnitudeMean | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeJerkMagnitudeMean | Numeric | Normalized, dimensionless |
| FrequencyBodyGyroscopeJerkMagnitudeStandardDeviation | Numeric | Normalized, dimensionless |
