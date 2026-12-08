# =============================================================
# 04 - Visualisation with base R graphics
# =============================================================
# In RStudio the plots appear in the "Plots" pane. The png()
# and dev.off() lines also save each plot to the output/ folder.

students <- read.csv("data/students.csv")
dir.create("output", showWarnings = FALSE)

# --- Histogram: distribution of one numeric variable ---------
png("output/histogram_scores.png", width = 800, height = 600)
hist(students$exam_score,
     main = "Distribution of exam scores",
     xlab = "Exam score", col = "steelblue", border = "white")
dev.off()

# --- Boxplot: compare groups ---------------------------------
png("output/boxplot_by_major.png", width = 800, height = 600)
boxplot(exam_score ~ major, data = students,
        main = "Exam score by major",
        xlab = "Major", ylab = "Exam score", col = "lightgreen")
dev.off()

# --- Bar chart: counts per category --------------------------
png("output/barplot_majors.png", width = 800, height = 600)
barplot(table(students$major),
        main = "Students per major", ylab = "Count", col = "orange")
dev.off()

# --- Scatter plot with a regression line ---------------------
png("output/scatter_hours_vs_score.png", width = 800, height = 600)
plot(students$study_hours, students$exam_score,
     main = "Study hours vs exam score",
     xlab = "Study hours per week", ylab = "Exam score",
     pch = 19, col = ifelse(students$passed, "darkgreen", "red"))
abline(lm(exam_score ~ study_hours, data = students), lwd = 2)
legend("bottomright", legend = c("Passed", "Failed"),
       col = c("darkgreen", "red"), pch = 19)
dev.off()

cat("Plots saved in the output/ folder\n")

# -------------------------------------------------------------
# Next step: ggplot2 (part of the tidyverse), the most popular
# plotting package in R. Install it once with:
#   install.packages("ggplot2")
# Then, for example:
#   library(ggplot2)
#   ggplot(students, aes(x = study_hours, y = exam_score, color = major)) +
#     geom_point(size = 3) +
#     geom_smooth(method = "lm", se = FALSE, color = "black") +
#     labs(title = "Study hours vs exam score")
