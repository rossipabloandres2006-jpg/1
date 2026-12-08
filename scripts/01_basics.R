# =============================================================
# 01 - R basics: values, variables, arithmetic and functions
# =============================================================
# Run a line in RStudio with Ctrl+Enter (Cmd+Enter on Mac),
# or run the whole file with: source("scripts/01_basics.R")

# --- R as a calculator ---------------------------------------
2 + 3
10 / 4
2^10
sqrt(81)
17 %% 5    # remainder (modulo)
17 %/% 5   # integer division

# --- Variables -----------------------------------------------
# "<-" is the usual way to assign a value in R ("=" also works)
age <- 21
name <- "Pablo"
is_student <- TRUE

# The basic data types
class(age)         # "numeric"
class(name)        # "character"
class(is_student)  # "logical"

# --- Printing and combining text -----------------------------
print(paste("Hello,", name))
cat("Next year you will be", age + 1, "years old\n")

# --- Comparisons and logic -----------------------------------
age > 18
age == 21
age != 30
(age > 18) & is_student   # AND
(age > 30) | is_student   # OR

# --- Conditionals --------------------------------------------
if (age >= 18) {
  print("Adult")
} else {
  print("Minor")
}

# --- Loops ---------------------------------------------------
for (i in 1:5) {
  cat("Iteration", i, "\n")
}

# --- Writing your own functions ------------------------------
celsius_to_fahrenheit <- function(celsius) {
  celsius * 9 / 5 + 32
}

celsius_to_fahrenheit(25)
celsius_to_fahrenheit(c(0, 37, 100))  # works on many values at once

# --- Getting help --------------------------------------------
# ?mean          opens the help page for mean()
# help.search("standard deviation")
