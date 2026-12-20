# Data Dictionary — YSF Cocoa Precision Agriculture Survey

## File Information

| Attribute | Value |
|-----------|-------|
| Filename | `dataset.xlsx` |
| Sheet name | `Data_for_analysis` |
| Observations (rows) | **331** |
| Variables (columns) | **34** (1 ID + 33 items) |
| Response scale | 5-point Likert (1 = Strongly Disagree → 5 = Strongly Agree) |
| Data collection year | 2024 |
| Population | Young Smart Farmers (YSF) registered with the Department of Agricultural Extension (DoAE), Thailand |
| Sampling strategy | Purposive sampling — YSFs from cocoa-growing provinces across 6 regions of Thailand |
| Missing values | None — all 331 responses are complete |

## Privacy and Ethics

The dataset contains **no personally identifiable information**. Respondents are identified only by sequential reference numbers (`N_Ref_Org`). All participants provided voluntary informed consent prior to completing the questionnaire. The study was conducted in accordance with the Declaration of Helsinki.

---

## Variable List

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

**Definition:** The degree to which important referents (family, peers, extension officers) believe the farmer should use the SPA system.

**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `SI1` | People who influence my behavior think I should use the SPA system |
| `SI2` | Agricultural extension officers recommend using the SPA system |
| `SI3` | My farming community members use or plan to use the SPA system |

---

### Construct 4: Facilitating Conditions (FC)

**Definition:** The degree to which organizational and technical infrastructure exists to support the use of the SPA system (internet, devices, technical support).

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

**Definition:** The farmers' cognitive trade-off between the perceived benefits of using the SPA system and the monetary cost.

**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `PV1` | The SPA system is reasonably priced |
| `PV2` | The SPA system provides good value for money |
| `PV3` | At the current price, the SPA system is worth the investment |

---

### Construct 7: Habit (HB)

**Definition:** The degree to which using spatial/precision technologies in farming has become automatic behavior for the farmer.

**Reference:** Venkatesh et al. (2012)

| Item | Description |
|------|-------------|
| `HB1` | Using digital/precision tools in farming has become a habit for me |
| `HB2` | I am accustomed to using precision agriculture technologies regularly |
| `HB3` | I must use precision agriculture tools in my farming activities |

---

### Construct 8: Trust (TR) — UTAUT2 Extension

**Definition:** The farmer's confidence in the accuracy, security, and reliability of the SPA system's data and outputs.

**Theoretical basis:** McKnight et al. (2002); extended to agricultural SPA context

| Item | Description |
|------|-------------|
| `TR1` | I trust that the SPA system provides accurate spatial information for cocoa farming |
| `TR2` | I trust that the SPA system will keep my farm data secure |
| `TR3` | I trust that the SPA system will perform as promised |

---

### Construct 9: Compatibility (CP) — UTAUT2 Extension

**Definition:** The degree to which using the SPA system is perceived to be consistent with the farmer's existing values, needs, and farming practices.

**Theoretical basis:** Rogers (1995) Diffusion of Innovations; extended to SPA adoption

| Item | Description |
|------|-------------|
| `CP1` | Using the SPA system is compatible with my current cocoa farming practices |
| `CP2` | Using the SPA system fits my farming lifestyle and needs |
| `CP3` | Using the SPA system is consistent with the way I like to manage my farm |

---

### Construct 10: Behavioral Intention (BI) — Endogenous

**Definition:** The strength of the farmer's intention to use the SPA system in cocoa cultivation in the future.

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

## Structural Model Paths

| Hypothesis | Path | Direction |
|------------|------|-----------|
| H1 | PE → BI | Positive |
| H2 | EE → BI | Positive |
| H3 | SI → BI | Positive |
| H4 | FC → BI | Positive |
| H5 | HM → BI | Positive |
| H6 | PV → BI | Positive |
| H7 | HB → BI | Positive |
| H8 | TR → BI | Positive |
| H9 | CP → BI | Positive |
| H10 | FC → UB | Positive |
| H11 | HB → UB | Positive |
| H12 | BI → UB | Positive |

---

## Descriptive Statistics Summary

| Construct | Items | Mean Range | SD Range |
|-----------|-------|-----------|---------|
| PE | PE1–PE3 | 3.98–4.11 | 0.70–0.82 |
| EE | EE1–EE3 | 3.95–4.09 | 0.71–0.80 |
| SI | SI1–SI3 | 3.91–4.07 | 0.74–0.83 |
| FC | FC1–FC3 | 3.89–4.03 | 0.73–0.84 |
| HM | HM1–HM3 | 3.97–4.15 | 0.71–0.82 |
| PV | PV1–PV3 | 3.70–3.92 | 0.72–0.85 |
| HB | HB1–HB3 | 3.85–4.02 | 0.76–0.88 |
| TR | TR1–TR3 | 3.98–4.12 | 0.72–0.83 |
| CP | CP1–CP3 | 3.78–3.99 | 0.71–0.84 |
| BI | BI1–BI3 | 3.95–4.10 | 0.73–0.85 |
| UB | UB1–UB3 | 3.82–4.00 | 0.71–0.83 |

> *See `../results/01_descriptive_stats.csv` for exact item-level statistics.*
