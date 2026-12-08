# =============================================================
# 03 - Importing a CSV and exploring the data
# =============================================================
# Open r-data-science.Rproj in RStudio first, so the working
# directory is the project folder and the paths below work.

students <- read.csv("data/students.csv")

# --- First look ----------------------------------------------
head(students)      # first 6 rows
str(students)       # column types
summary(students)   # quick statistics per column
dim(students)       # rows and columns

# Check for missing values
colSums(is.na(students))

# --- Descriptive statistics ----------------------------------
mean(students$exam_score)
sd(students$exam_score)
range(students$study_hours)
quantile(students$exam_score)

# How many students per major?
table(students$major)

# Proportion of students who passed
mean(students$passed)

# --- Grouped summaries ---------------------------------------
# Average exam score per major
aggregate(exam_score ~ major, data = students, FUN = mean)

# Several statistics at once with tapply
tapply(students$study_hours, students$major, mean)

# --- Filtering -----------------------------------------------
data_science <- subset(students, major == "Data Science")
data_science

hard_workers <- subset(students, study_hours >= 10, select = c(name, exam_score))
hard_workers

# --- Relationship between two variables ----------------------
# Correlation: from -1 (opposite) to 1 (move together)
cor(students$study_hours, students$exam_score)

# A simple linear model: does studying predict the exam score?
model <- lm(exam_score ~ study_hours, data = students)
summary(model)
coef(model)

# Predict the score for someone who studies 13 hours
predict(model, newdata = data.frame(study_hours = 13))
