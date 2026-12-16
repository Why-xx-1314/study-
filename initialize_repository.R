# ============================================================
# Personal Academic Knowledge Repository
# Author: Haoyi Wang
# Purpose: Initialize academic subjects and study documentation
# ============================================================

# 1. Verify repository
stopifnot(dir.exists(".git"))
stopifnot(basename(getwd()) == "study-")

# 2. Define academic subjects
subjects <- c(
  "01-Retail-and-Supply-Chain" = "Retail and Supply Chain",
  "02-Cost-Benefit-Analysis" = "Cost-Benefit Analysis",
  "03-Capstone" = "Capstone Project",
  "04-Empirical-Methods" = "Empirical Methods",
  "05-Industrial-Economics" = "Industrial Economics",
  "06-Business-Finance" = "Business Finance",
  "07-Corporate-Finance" = "Corporate Finance",
  "08-Financial-Accounting" = "Financial Accounting",
  "09-Corporate-Accounting" = "Corporate Accounting",
  "10-Econometrics" = "Econometrics",
  "11-Advanced-Calculus" = "Advanced Calculus",
  "12-Stochastic-Calculus-and-Numerical-Analysis" =
    "Stochastic Calculus and Numerical Analysis",
  "13-Macroeconomics" = "Macroeconomics",
  "14-Microeconomics" = "Microeconomics",
  "15-Principles-of-Marketing" = "Principles of Marketing"
)

# 3. Create folders and README files
for (folder in names(subjects)) {
  
  dir.create(
    folder,
    recursive = TRUE,
    showWarnings = FALSE
  )
  
  readme_path <- file.path(folder, "README.md")
  
  if (!file.exists(readme_path)) {
    
    writeLines(
      c(
        paste0("# ", subjects[[folder]]),
        "",
        "## Overview",
        "",
        "## Key Concepts",
        "",
        "## Study Notes",
        "",
        "## Readings",
        "",
        "## Models and Applications",
        "",
        "## Projects",
        "",
        "## Personal Reflections",
        ""
      ),
      readme_path
    )
    
    cat("[Created]", folder, "\n")
    
  } else {
    
    cat("[Already exists]", folder, "\n")
    
  }
}

# 4. Validate repository structure
folders <- names(subjects)

cat("\n========================================\n")
cat("Repository Initialization Summary\n")
cat("========================================\n")

cat("Total subjects:", length(subjects), "\n")
cat("Verified folders:", sum(dir.exists(folders)), "\n")
cat("Verified README files:",
    sum(file.exists(file.path(folders, "README.md"))), "\n")

stopifnot(
  all(dir.exists(folders)),
  all(file.exists(file.path(folders, "README.md")))
)

# 5. Display repository contents
cat("\nRepository Contents:\n")
print(list.files())

# 6. Check Git status
cat("\nGit Status:\n")
system("git status --short")

cat("\nRepository initialization completed successfully.\n")
