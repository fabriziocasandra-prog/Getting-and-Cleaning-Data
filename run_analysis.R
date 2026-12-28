# Getting and Cleaning Data - Course Project
# Analisi del dataset UCI HAR
# Download del dataset originale, se necessario

fileUrl <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"

if (!dir.exists("UCI HAR Dataset")) {
  
  if (!file.exists("Dataset.zip")) {
    download.file(
      fileUrl,
      destfile = "Dataset.zip",
      mode = "wb"
    )
  }
  
  unzip("Dataset.zip")
}
# 1. Caricamento dei dati

features <- read.table("UCI HAR Dataset/features.txt")

activity_labels <- read.table(
  "UCI HAR Dataset/activity_labels.txt"
)

X_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

X_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")


# 2. Unione training e test

X <- rbind(X_train, X_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

merged_data <- cbind(subject, y, X)

names(merged_data)[1:2] <- c("subject", "activity")


# 3. Selezione delle variabili mean() e std()

selected_features <- grep(
  "-mean\\(\\)|-std\\(\\)",
  features$V2
)

selected_columns <- c(1, 2, selected_features + 2)

selected_data <- merged_data[, selected_columns]


# 4. Assegnazione dei nomi delle attività

selected_data$activity <- activity_labels$V2[
  match(selected_data$activity, activity_labels$V1)
]


# 5. Assegnazione dei nomi descrittivi alle variabili

variable_names <- features$V2[selected_features]

variable_names <- gsub("^t", "Time", variable_names)
variable_names <- gsub("^f", "Frequency", variable_names)
variable_names <- gsub("Acc", "Acceleration", variable_names)
variable_names <- gsub("Gyro", "Gyroscope", variable_names)
variable_names <- gsub("Mag", "Magnitude", variable_names)

variable_names <- gsub("-mean\\(\\)", "Mean", variable_names)
variable_names <- gsub("-std\\(\\)", "StandardDeviation", variable_names)
variable_names <- gsub("-", "", variable_names)

names(selected_data)[3:68] <- variable_names

names(selected_data) <- gsub(
  "BodyBody",
  "Body",
  names(selected_data)
)

# 6. Creazione del dataset ordinato

tidy_data <- aggregate(
  selected_data[, 3:68],
  by = list(
    subject = selected_data$subject,
    activity = selected_data$activity
  ),
  FUN = mean
)


# 7. Esportazione del dataset finale

write.table(
  tidy_data,
  file = "tidy_data.txt",
  row.names = FALSE,
  quote = FALSE
)


# 8. Verifica finale

print(dim(tidy_data))