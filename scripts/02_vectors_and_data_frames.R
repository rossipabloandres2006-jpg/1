# =============================================================
# 02 - Vectors, lists and data frames
# =============================================================

# --- Vectors: the most basic data structure in R -------------
scores <- c(88, 61, 93, 48, 72)
names(scores) <- c("Ana", "Bruno", "Carla", "Diego", "Elena")
scores

length(scores)
mean(scores)
median(scores)
sd(scores)        # standard deviation
summary(scores)

# Indexing (R starts counting at 1, not 0!)
scores[1]
scores[2:4]
scores["Carla"]
scores[scores > 70]   # filter with a logical condition

# Operations are "vectorised": they apply to every element
scores + 5
scores / 100

# Sequences and repetition
1:10
seq(0, 100, by = 25)
rep("a", 3)

# --- Factors: categorical data -------------------------------
majors <- factor(c("Biology", "Economics", "Biology", "Data Science"))
levels(majors)
table(majors)

# --- Lists: can hold different types together ----------------
student <- list(name = "Ana", age = 20, courses = c("Stats", "R", "SQL"))
student$name
student$courses[2]
str(student)

# --- Data frames: tables, like a spreadsheet -----------------
df <- data.frame(
  name  = c("Ana", "Bruno", "Carla", "Diego"),
  age   = c(20, 22, 21, 23),
  score = c(88, 61, 93, 48)
)

df
str(df)       # structure: column names and types
nrow(df)
ncol(df)
names(df)

# Selecting columns and rows: df[rows, columns]
df$score
df[, "name"]
df[1, ]
df[df$score > 60, ]
df[df$age < 22, c("name", "score")]

# Adding a new column
df$passed <- df$score >= 60
df

# Sorting
df[order(df$score, decreasing = TRUE), ]
