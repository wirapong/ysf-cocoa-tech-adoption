# YSF Cocoa Technology Adoption — Research Data & Analysis Code

## Project Title

**Factors Influencing Behavioral Intention and Use Behavior Toward a Spatial Precision Agriculture System for Cocoa Cultivation Among Young Smart Farmers in Thailand: A PLS-SEM Approach**

**โครงการวิจัย:** การพัฒนาระบบเกษตรแม่นยำเชิงพื้นที่สำหรับการปลูกโกโก้ในกลุ่มเกษตรกรรุ่นใหม่ของประเทศไทย  
*(SPATIAL PRECISION AGRICULTURE SYSTEM DEVELOPMENT FOR COCOA CULTIVATION IN THAILAND'S YOUNG SMART FARMER)*

---

## Authors

| Role | Name | Affiliation |
|------|------|-------------|
| PhD Candidate | **Tassanee Lunrasri** (ทัศนีย์ ลุนราศรี) | Faculty of Humanities and Social Sciences, Khon Kaen University, Thailand |
| Supervisor | **Assoc. Prof. Dr. Wirapong Chansanam** (รศ.ดร.วิระพงศ์ จันท์สนาม) | Faculty of Humanities and Social Sciences, Khon Kaen University, Thailand |
| Co-Supervisor | **Asst. Prof. Dr. Lan Thi Nguyen** | Faculty of Humanities and Social Sciences, Khon Kaen University, Thailand |
---

## Abstract

Spatial precision agriculture (SPA) technologies hold considerable promise for improving the productivity and sustainability of cocoa cultivation in Thailand. This study examined the factors influencing behavioral intention (BI) and use behavior (UB) toward a SPA system for cocoa cultivation among Young Smart Farmers (YSFs) in Thailand, extending the Unified Theory of Acceptance and Use of Technology 2 (UTAUT2) framework with Trust (TR) and Compatibility (CP). A quantitative cross-sectional survey was conducted with 331 YSFs registered with the Department of Agricultural Extension (DoAE) from cocoa-growing provinces spanning six regions of Thailand. The instrument comprised 33 reflective items across 11 constructs on a five-point Likert scale. PLS-SEM was performed using the `seminr` package (R 4.6.0) with 5,000 bootstrap resamples. The model explained 74.8% of the variance in BI (R² = 0.748) and 72.9% of the variance in UB (R² = 0.729). Seven of twelve hypotheses were supported: Performance Expectancy (β = 0.251, *p* = 0.034), Hedonic Motivation (β = 0.280, *p* = 0.012), Habit (β = 0.344, *p* = 0.016), Trust (β = 0.189, *p* = 0.009), and Compatibility (β = 0.318, *p* < 0.001) positively predicted BI; Facilitating Conditions directly supported UB (β = 0.115, *p* = 0.021); and BI strongly predicted UB (β = 0.806, *p* < 0.001).

---

## ⚠️ Data Availability

**The raw survey dataset is not publicly available in this repository.**

In compliance with the conditions of the human research ethics approval governing this study, participant-level survey data cannot be openly disseminated. This restriction reflects the terms under which participants' consent was obtained and applicable data protection obligations.

**Researchers requiring access to the dataset** for replication or secondary analysis may submit a formal request to the corresponding author (see [Data Access Request](#data-access-request)). All other research outputs—analysis code, bootstrapped results, and the manuscript draft—are openly available in this repository.

A full codebook describing all 34 variables in the dataset is provided in [`data/DATA_DESCRIPTION.md`](data/DATA_DESCRIPTION.md).

---

## Data Access Request

To request access to the survey dataset, please contact:

**Corresponding Author:**  
Assoc. Prof. Dr. Wirapong Chansanam (รศ.ดร.วิระพงศ์ จันท์สนาม)  
Faculty of Humanities and Social Sciences, Khon Kaen University  
Khon Kaen 40002, Thailand  
📧 wirach@kku.ac.th

**Co-Author:**  
Asst. Prof. Dr. Lan Thi Nguyen
Faculty of Humanities and Social Sciences, Khon Kaen University  
Khon Kaen 40002, Thailand  
📧 nguyenth@kku.ac.th

**PhD Candidate:**  
Tassanee Lunrasri (ทัศนีย์ ลุนราศรี)  
Faculty of Humanities and Social Sciences, Khon Kaen University
📧 tassanee.l@kkumail.com

Your request should include: (1) name, affiliation, and institutional email; (2) intended use of the data; (3) confirmation of compliance with the original ethics approval conditions; and (4) any applicable institutional ethics clearance.

---

## Repository Structure

```
ysf-cocoa-tech-adoption/
├── README.md                          # This file
├── LICENSE                            # MIT (code) / CC BY 4.0 (results & manuscript)
├── CITATION.cff                       # Machine-readable citation
├── PROJECT_DESCRIPTION.md             # Full research project background
├── data/
│   ├── DATA_DESCRIPTION.md            # Full codebook — all 34 variables described
│   └── [dataset.xlsx not available]   # Restricted per ethics approval — request via email
├── analysis/
│   └── pls_sem_analysis.R             # Complete PLS-SEM R analysis script
├── results/
│   ├── 01_descriptive_stats.csv       # Item means and SDs (n = 331)
│   ├── 02_outer_loadings.csv          # Outer loadings (measurement model)
│   ├── 03_reliability_AVE.csv         # Reliability and convergent validity (α, ρA, ρC, AVE)
│   ├── 04_htmt.csv                    # HTMT discriminant validity matrix
│   ├── 05_paths_R2.csv                # Structural path coefficients and R²
│   ├── 06_vif.csv                     # Variance Inflation Factors
│   ├── 07_f2.csv                      # Cohen's f² effect sizes
│   ├── 08_boot_paths.csv              # Bootstrapped paths (5,000 resamples)
│   ├── 09_boot_loadings.csv           # Bootstrapped outer loadings
│   └── 10_boot_htmt.csv               # Bootstrapped HTMT ratios
└── manuscript/
    └── manuscript_draft.md            # Full manuscript draft (Markdown)
```

---

## Theoretical Framework

This study applies an extended **UTAUT2** (Venkatesh, Thong, & Xu, 2012) framework. The original seven constructs—Performance Expectancy (PE), Effort Expectancy (EE), Social Influence (SI), Facilitating Conditions (FC), Hedonic Motivation (HM), Price Value (PV), and Habit (HB)—are supplemented with two domain-specific extensions: **Trust (TR)** and **Compatibility (CP)**.

### Constructs and Hypotheses

| Code | Construct | Role | Hypotheses |
|------|-----------|------|------------|
| PE | Performance Expectancy | Exogenous | H1: PE → BI |
| EE | Effort Expectancy | Exogenous | H2: EE → BI |
| SI | Social Influence | Exogenous | H3: SI → BI |
| FC | Facilitating Conditions | Exogenous | H4: FC → BI; H10: FC → UB |
| HM | Hedonic Motivation | Exogenous | H5: HM → BI |
| PV | Price Value | Exogenous | H6: PV → BI |
| HB | Habit | Exogenous | H7: HB → BI; H11: HB → UB |
| TR | Trust *(extension)* | Exogenous | H8: TR → BI |
| CP | Compatibility *(extension)* | Exogenous | H9: CP → BI |
| BI | Behavioral Intention | Endogenous | H12: BI → UB |
| UB | Use Behavior | Endogenous (final) | — |

---

## Structural Model

![PLS-SEM Structural Model — Spatial Precision Agriculture Adoption by Thai Young Smart Farmers](figures/PLS_SEM_Thai_YSF_Cocoa-21122026.png)

*Figure 1. Extended UTAUT2 structural model for spatial precision agriculture adoption among Young Smart Farmers in Thailand (n = 331).*

---

## Key Results

### Model Explanatory Power

| Endogenous Construct | R² | Adjusted R² |
|----------------------|----|-------------|
| Behavioral Intention (BI) | **0.748** | 0.738 |
| Use Behavior (UB) | **0.729** | 0.724 |

### Measurement Model — All Constructs Met Thresholds ✅

| Construct | Cronbach's α | ρA | ρC | AVE |
|-----------|-------------|-----|-----|-----|
| PE | 0.930 | 0.933 | 0.931 | 0.818 |
| EE | 0.950 | 0.952 | 0.950 | 0.865 |
| SI | 0.896 | 0.900 | 0.896 | 0.742 |
| FC | 0.899 | 0.908 | 0.899 | 0.749 |
| HM | 0.940 | 0.948 | 0.940 | 0.841 |
| PV | 0.933 | 0.934 | 0.933 | 0.823 |
| HB | 0.882 | 0.885 | 0.882 | 0.713 |
| TR | 0.937 | 0.938 | 0.937 | 0.832 |
| CP | 0.932 | 0.933 | 0.932 | 0.821 |
| BI | 0.942 | 0.946 | 0.943 | 0.848 |
| UB | 0.966 | 0.966 | 0.966 | 0.904 |

Discriminant validity: HTMT maximum = 0.846 (threshold < 0.90) ✅

### Hypothesis Testing (7/12 Supported)

| H | Path | β | t | p-value | f² | Decision |
|---|------|---|---|---------|-----|----------|
| H1 | PE → BI | 0.251 | 2.12 | 0.034 | 0.102 | ✅ Supported |
| H2 | EE → BI | −0.169 | 1.66 | 0.098 | 0.044 | ❌ Not Supported |
| H3 | SI → BI | 0.163 | 1.89 | 0.059 | 0.054 | ❌ Not Supported |
| H4 | FC → BI | −0.197 | 2.40 | 0.016 | 0.090 | ❌ Not Supported (sign reversed) |
| H5 | HM → BI | **0.280** | 2.52 | 0.012 | 0.143 | ✅ Supported |
| H6 | PV → BI | −0.185 | 1.80 | 0.072 | 0.058 | ❌ Not Supported |
| H7 | HB → BI | **0.344** | 2.40 | 0.016 | 0.166 | ✅ Supported |
| H8 | TR → BI | 0.189 | 2.61 | 0.009 | 0.098 | ✅ Supported |
| H9 | CP → BI | **0.318** | 3.63 | <0.001 | 0.177 | ✅ Supported |
| H10 | FC → UB | 0.115 | 2.31 | 0.021 | 0.041 | ✅ Supported |
| H11 | HB → UB | 0.012 | 0.15 | 0.877 | 0.000 | ❌ Not Supported |
| H12 | BI → UB | **0.806** | 15.44 | <0.001 | 1.005 | ✅ Supported |

---

## How to Reproduce the Analysis

### Requirements

```r
# R packages (tested with R 4.6.0, seminr 2.4.2)
install.packages(c("readxl", "dplyr", "seminr"))
```

> **Note:** The analysis script (`analysis/pls_sem_analysis.R`) requires the survey dataset, which is available upon request (see [Data Access Request](#data-access-request)). The bootstrapped outputs in `results/` can be inspected without the raw data.

### Steps (once dataset is obtained)

```bash
git clone https://github.com/wirapong/ysf-cocoa-tech-adoption.git
cd ysf-cocoa-tech-adoption

# Place dataset.xlsx in the data/ directory, then run:
Rscript analysis/pls_sem_analysis.R
# Results saved to results/
```

> The bootstrap step (5,000 resamples) takes approximately 5–10 minutes.

---

## Citation

If you use this code, results, or findings, please cite:

> Lunrasri, T., Nguyen, L.T., & Chansanam, W. (2026). Factors influencing behavioral intention and use behavior toward a spatial precision agriculture system for cocoa cultivation among Young Smart Farmers in Thailand: A PLS-SEM approach. *[Journal Name]*. https://doi.org/[DOI]

**BibTeX:**
```bibtex
@article{lunrasri2026cocoa,
  title   = {Factors Influencing Behavioral Intention and Use Behavior Toward a Spatial Precision Agriculture System for Cocoa Cultivation Among Young Smart Farmers in Thailand: A PLS-SEM Approach},
  author  = {Lunrasri, Tassanee, Nguyen, Lan Thi, and Chansanam, Wirapong},
  journal = {[Journal Name]},
  year    = {2026},
  doi     = {[DOI]},
  url     = {https://github.com/wirapong/ysf-cocoa-tech-adoption}
}
```

---

## License

| Component | License |
|-----------|---------|
| Analysis code (`analysis/`) | [MIT](LICENSE) |
| Results (`results/`) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| Manuscript draft (`manuscript/`) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| Survey dataset | **Restricted** — not publicly available; see [Data Access Request](#data-access-request) |

---

## Ethical Approval

This study was conducted in accordance with the Declaration of Helsinki. This study received an Exemption Determination from the Khon Kaen University Ethics Committee for Human Research (KKUEC), Ref. KKU 660201.2.3/1305, dated 1 April 2026 (Protocol HE693145; Exemption Determination under Regulation 6.2 — survey research; KKUEC meeting 9/2569, 26 March 2026). All participants provided voluntary informed consent in accordance with the Declaration of Helsinki. All participants were informed of the study's purpose and provided voluntary consent before completing the survey. The raw survey dataset is not publicly shared in compliance with the conditions of the ethics approval; it is available upon request to the corresponding author for legitimate research purposes.

---

## Acknowledgments

The authors thank the Department of Agricultural Extension (DoAE), Thailand, for facilitating access to the Young Smart Farmer network, and all 331 YSF participants across six regions of Thailand for their contributions to this research. This work is part of the doctoral dissertation of Tassanee Lunrasri at the Faculty of Informatics, Khon Kaen University, Thailand.
