# Data Dictionary — YSF Cocoa Precision Agriculture Survey

## ⚠️ Data Access Notice

The raw survey dataset supporting this study is **not publicly available** in this repository in compliance with the requirements of the human research ethics approval governing this project. The ethics committee's conditions of approval prohibit open dissemination of participant-level survey data.

**Researchers who wish to access the dataset for replication or secondary analysis may submit a formal data access request to the corresponding author** (see [Data Access Request](#data-access-request) below). Requests will be evaluated individually against the ethics approval conditions and applicable data protection regulations.

---

## Data Access Request

To request access to the survey dataset, please contact:

**Corresponding Author:**  
Assoc. Prof. Dr. Wirapong Chansanam (รศ.ดร.วิระพงศ์ จันท์สนาม)  
Faculty of Informatics, Khon Kaen University  
Khon Kaen 40002, Thailand  
📧 wirach@kku.ac.th

**PhD Candidate:**  
Tassanee Lunrasri (ทัศนีย์ ลุนราศรี)  
Faculty of Informatics, Khon Kaen University  
*(please use the supervisor's email below for initial contact)*

Your request should include:
1. Your name, affiliation, and institutional email address
2. A brief description of the intended use of the data (e.g., replication, meta-analysis, secondary research)
3. Confirmation that your use will comply with the original ethics approval conditions
4. Any applicable ethics approval from your own institution, if required

---

## File Information (Dataset Description)

| Attribute | Value |
|-----------|-------|
| Filename | `dataset.xlsx` *(restricted — not publicly available)* |
| Sheet name | `Data_for_analysis` |
| Observations (rows) | **331** |
| Variables (columns) | **34** (1 ID + 33 items) |
| Response scale | 5-point Likert (1 = Strongly Disagree → 5 = Strongly Agree) |
| Data collection year | 2024 |
| Population | Young Smart Farmers (YSF) registered with the Department of Agricultural Extension (DoAE), Thailand |
| Sampling strategy | Purposive sampling — YSFs from cocoa-growing provinces across 6 regions of Thailand |
| Missing values | None — all 331 responses are complete |

---

## Privacy and Ethics

All data were collected with participants' voluntary informed consent in accordance with the Declaration of Helsinki. The dataset contains no personally identifiable information; respondents are identified only by sequential reference numbers (`N_Ref_Org`). Data collection and storage comply with the conditions of the KKUEC Exemption Determination (Ref. KKU 660201.2.3/1305, Protocol HE693145, dated 1 April 2026). The exemption was determined at KKUEC meeting 9/2569, 26 March 2026.

The restriction on open data sharing reflects the ethics approval conditions under which participants' consent was obtained and is not an indication of data quality or completeness. Summary-level results (means, standard deviations, reliability indices, path coefficients, and bootstrap intervals) are reported in full in the published manuscript and in the `../results/` directory of this repository.

---

## Variable List

The codebook below describes all 34 variables in the dataset to support transparency and replication planning.

### Administrative Variable

| Variable | Type | Description |
|----------|------|-------------|
| `N_Ref_Org` | Integer | Sequential reference number (1–331); no personal identifiers |

---

### Construct 1: Performance Expectancy (PE)

**Definition:** The degree to which a farmer believes that using the Spatial Precision Agriculture (SPA) system will help improve job performance in cocoa cultivation.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `PE1` | Using the SPA system will improve my cocoa farm productivity |
| `PE2` | Using the SPA system will increase my chances of achieving better yields |
| `PE3` | Using the SPA system will help me manage my cocoa farm more efficiently |

---

### Construct 2: Effort Expectancy (EE)

**Definition:** The degree of ease associated with using the SPA system.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `EE1` | Learning to operate the SPA system is easy for me |
| `EE2` | My interaction with the SPA system is clear and understandable |
| `EE3` | The SPA system is easy to use |

---

### Construct 3: Social Influence (SI)

**Definition:** The degree to which important referents believe the farmer should use the SPA system.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `SI1` | People who influence my behavior think I should use the SPA system |
| `SI2` | Agricultural extension officers recommend using the SPA system |
| `SI3` | My farming community members use or plan to use the SPA system |

---

### Construct 4: Facilitating Conditions (FC)

**Definition:** The degree to which organizational and technical infrastructure exists to support system use.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `FC1` | I have the resources necessary to use the SPA system |
| `FC2` | I have the knowledge necessary to use the SPA system |
| `FC3` | There is adequate technical support available for the SPA system |

---

### Construct 5: Hedonic Motivation (HM)

**Definition:** The fun or enjoyment derived from using the SPA system.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `HM1` | Using the SPA system is fun |
| `HM2` | Using the SPA system is enjoyable |
| `HM3` | Using the SPA system is very entertaining |

---

### Construct 6: Price Value (PV)

**Definition:** The farmers' cognitive trade-off between the perceived benefits and the monetary cost of the SPA system.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `PV1` | The SPA system is reasonably priced |
| `PV2` | The SPA system provides good value for money |
| `PV3` | At the current price, the SPA system is worth the investment |

---

### Construct 7: Habit (HB)

**Definition:** The degree to which using spatial/precision technologies in farming has become automatic behavior.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `HB1` | Using digital/precision tools in farming has become a habit for me |
| `HB2` | I am accustomed to using precision agriculture technologies regularly |
| `HB3` | I must use precision agriculture tools in my farming activities |

---

### Construct 8: Trust (TR) — UTAUT2 Extension

**Definition:** The farmer's confidence in the accuracy, security, and reliability of the SPA system.  
**Theoretical basis:** McKnight et al. (2002); extended to agricultural SPA context

| Item | Description |
|------|-------------|
| `TR1` | I trust that the SPA system provides accurate spatial information for cocoa farming |
| `TR2` | I trust that the SPA system will keep my farm data secure |
| `TR3` | I trust that the SPA system will perform as promised |

---

### Construct 9: Compatibility (CP) — UTAUT2 Extension

**Definition:** The degree to which the SPA system is consistent with the farmer's existing values, needs, and practices.  
**Theoretical basis:** Rogers (1995) Diffusion of Innovations

| Item | Description |
|------|-------------|
| `CP1` | Using the SPA system is compatible with my current cocoa farming practices |
| `CP2` | Using the SPA system fits my farming lifestyle and needs |
| `CP3` | Using the SPA system is consistent with the way I like to manage my farm |

---

### Construct 10: Behavioral Intention (BI) — Endogenous

**Definition:** The strength of the farmer's intention to use the SPA system in cocoa cultivation.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `BI1` | I intend to use the SPA system for my cocoa farming in the future |
| `BI2` | I will use the SPA system for cocoa farm management decisions |
| `BI3` | I plan to adopt the SPA system for cocoa cultivation in the near future |

---

### Construct 11: Use Behavior (UB) — Endogenous (Final Outcome)

**Definition:** The farmer's actual use of the SPA system for cocoa cultivation activities.  
**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `UB1` | I use the SPA system regularly in my cocoa farming activities |
| `UB2` | I have adopted the SPA system to support my farm management decisions |
| `UB3` | I actively use spatial precision tools in my cocoa cultivation |

---

## Response Scale

| Score | Label (English) | Label (Thai) |
|-------|-----------------|--------------|
| 1 | Strongly Disagree | ไม่เห็นด้วยอย่างยิ่ง |
| 2 | Disagree | ไม่เห็นด้วย |
| 3 | Neutral | เป็นกลาง |
| 4 | Agree | เห็นด้วย |
| 5 | Strongly Agree | เห็นด้วยอย่างยิ่ง |

---

## Available Summary Results

Although the raw dataset cannot be shared openly, the following aggregate and model-level outputs are available in the `../results/` directory:

| File | Contents |
|------|----------|
| `01_descriptive_stats.csv` | Item-level means and standard deviations (N = 331) |
| `02_outer_loadings.csv` | Outer loadings for all 33 items |
| `03_reliability_AVE.csv` | Cronbach's α, ρA, ρC, AVE per construct |
| `04_htmt.csv` | HTMT discriminant validity matrix |
| `05_paths_R2.csv` | Structural path coefficients and R² |
| `06_vif.csv` | Variance Inflation Factors |
| `07_f2.csv` | Cohen's f² effect sizes |
| `08_boot_paths.csv` | Bootstrapped paths (β, SE, t, 95% CI, p-value) |
| `09_boot_loadings.csv` | Bootstrapped outer loadings |
| `10_boot_htmt.csv` | Bootstrapped HTMT ratios |
