setwd("/Users/wirapongc/Library/CloudStorage/GoogleDrive-wirach@kku.ac.th/My Drive/OpenClawMacMini/Tassanee/PLS-SEM")

for (pkg in c("readxl","dplyr","seminr")) {
  if (!require(pkg, character.only=TRUE, quietly=TRUE))
    install.packages(pkg, repos="https://cran.r-project.org", quiet=TRUE)
  library(pkg, character.only=TRUE, quietly=TRUE)
}

dir.create("R_output", showWarnings=FALSE)

dat <- read_excel("dataset.xlsx", sheet="Data_for_analysis")
names(dat) <- trimws(names(dat))
cat("Dims:", nrow(dat), "x", ncol(dat), "\n")

items <- c("PE1","PE2","PE3","EE1","EE2","EE3","SI1","SI2","SI3",
           "FC1","FC2","FC3","HM1","HM2","HM3","PV1","PV2","PV3",
           "HB1","HB2","HB3","TR1","TR2","TR3","CP1","CP2","CP3",
           "BI1","BI2","BI3","UB1","UB2","UB3")

dat[items] <- lapply(dat[items], function(x) as.numeric(as.character(x)))

missing_counts <- sapply(dat[items], function(x) sum(is.na(x)))
cat("Missing values:\n"); print(missing_counts)

n_before <- nrow(dat)
analysis_dat <- dat %>% filter(if_all(all_of(items), ~ !is.na(.)))
n_after <- nrow(analysis_dat)
cat("N before:", n_before, "| N after:", n_after, "\n")

# Descriptive statistics
desc_df <- data.frame(
  Item = items,
  N    = sapply(analysis_dat[items], function(x) sum(!is.na(x))),
  Mean = round(sapply(analysis_dat[items], mean, na.rm=TRUE), 3),
  SD   = round(sapply(analysis_dat[items], sd,   na.rm=TRUE), 3),
  Min  = sapply(analysis_dat[items], min, na.rm=TRUE),
  Max  = sapply(analysis_dat[items], max, na.rm=TRUE)
)
write.csv(desc_df, "R_output/01_descriptive_stats.csv", row.names=FALSE)
cat("Descriptive stats done.\n")

# Measurement model
mm <- constructs(
  reflective("PE", multi_items("PE", 1:3)),
  reflective("EE", multi_items("EE", 1:3)),
  reflective("SI", multi_items("SI", 1:3)),
  reflective("FC", multi_items("FC", 1:3)),
  reflective("HM", multi_items("HM", 1:3)),
  reflective("PV", multi_items("PV", 1:3)),
  reflective("HB", multi_items("HB", 1:3)),
  reflective("TR", multi_items("TR", 1:3)),
  reflective("CP", multi_items("CP", 1:3)),
  reflective("BI", multi_items("BI", 1:3)),
  reflective("UB", multi_items("UB", 1:3))
)

# Structural model
sm <- relationships(
  paths(from=c("PE","EE","SI","FC","HM","PV","HB","TR","CP"), to="BI"),
  paths(from=c("FC","HB","BI"), to="UB")
)

# seminr requires a plain data.frame, not a tibble
analysis_dat <- as.data.frame(analysis_dat)

cat("Estimating PLS model...\n")
pls_model <- estimate_pls(data=analysis_dat, measurement_model=mm, structural_model=sm)
ms <- summary(pls_model)

cat("\n=== OUTER LOADINGS ===\n");     print(ms$loadings)
cat("\n=== RELIABILITY & AVE ===\n"); print(ms$reliability)
cat("\n=== HTMT ===\n");               print(ms$validity$htmt)
cat("\n=== PATHS & R2 ===\n");         print(ms$paths)
cat("\n=== VIF ===\n");                print(ms$vif_antecedents)
cat("\n=== f2 ===\n");                 print(ms$fSquare)

write.csv(as.data.frame(ms$loadings),          "R_output/02_outer_loadings.csv")
write.csv(as.data.frame(ms$reliability),        "R_output/03_reliability_AVE.csv")
write.csv(as.data.frame(ms$validity$htmt),      "R_output/04_htmt.csv")
write.csv(as.data.frame(ms$paths),              "R_output/05_paths_R2.csv")
write.csv(as.data.frame(ms$vif_antecedents),    "R_output/06_vif.csv")
write.csv(as.data.frame(ms$fSquare),            "R_output/07_f2.csv")

cat("\nBootstrapping (5000 resamples)...\n")
set.seed(2026)
boot_model <- bootstrap_model(seminr_model=pls_model, nboot=5000, cores=2, seed=2026)
bs <- summary(boot_model, alpha=0.05)

cat("\n=== BOOT PATHS ===\n");    print(bs$bootstrapped_paths)
cat("\n=== BOOT LOADINGS ===\n"); print(bs$bootstrapped_loadings)
cat("\n=== BOOT HTMT ===\n");     print(bs$bootstrapped_HTMT)

write.csv(as.data.frame(bs$bootstrapped_paths),    "R_output/08_boot_paths.csv")
write.csv(as.data.frame(bs$bootstrapped_loadings), "R_output/09_boot_loadings.csv")
write.csv(as.data.frame(bs$bootstrapped_HTMT),     "R_output/10_boot_htmt.csv")

cat("\nAll done. Results in R_output/\n")
