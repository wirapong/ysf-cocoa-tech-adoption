# Research Project Description

## Full Title

**Spatial Precision Agriculture System Development for Cocoa Cultivation in Thailand's Young Smart Farmer**

**ชื่อโครงการวิจัย (ภาษาไทย):** การพัฒนาระบบเกษตรแม่นยำเชิงพื้นที่สำหรับการปลูกโกโก้ในกลุ่มเกษตรกรรุ่นใหม่ของประเทศไทย

---

## Research Team

| Name | Role | Institution |
|------|------|-------------|
| **Tassanee Lunrasri** (ทัศนีย์ ลุนราศรี) | PhD Candidate | Faculty of Humanities and Social Sciences, Khon Kaen University |
| **Assoc. Prof. Dr. Wirapong Chansanam** (รศ.ดร.วิระพงศ์ จันท์สนาม) | Doctoral Supervisor | Faculty of Humanities and Social Sciences, Khon Kaen University |
| **Asst. Prof. Dr. Lan Thi Nguyen** | Co-Supervisor / Co-Researcher | Faculty of Humanities and Social Science, Khon Kaen University |

**Institution:** คณะมนุษยศาสตร์และสังคมศาสตร์ มหาวิทยาลัยขอนแก่น (Faculty of Humanities and Social Sciences, Khon Kaen University, Khon Kaen 40002, Thailand)

---

## Overview and Motivation

Cocoa (*Theobroma cacao* L.) is an economically and strategically important smallholder crop in Thailand, with cultivation concentrated in southern and eastern provinces. The Thai government, through the Department of Agricultural Extension (DoAE), has launched the **Young Smart Farmer (YSF)** program to transition the next generation of farmers toward technology-enabled, data-driven agriculture. Spatial precision agriculture (SPA) technologies—encompassing geographic information systems (GIS), remote sensing, IoT sensors, drones, and machine learning-driven decision support—offer transformative potential for cocoa productivity, land suitability assessment, and sustainable resource management.

Despite these opportunities, SPA adoption among Thai YSFs remains nascent. Understanding the behavioral determinants of SPA adoption is essential for designing effective technology transfer strategies, training programs, and policy interventions.

---

## Research Objectives

This research is structured as a **two-phase Research & Development (R&D)** study:

### Phase 1 — Behavioral Adoption Study (This Repository)
1. Identify factors influencing YSFs' behavioral intention (BI) and use behavior (UB) toward the SPA system using an **extended UTAUT2 framework** (adding Trust and Compatibility).
2. Validate a 12-path structural equation model using **PLS-SEM** with 331 YSF respondents from across Thailand.

### Phase 2 — System Development (Future Work)
3. Develop a **machine learning model** (using PyTorch/TensorFlow + WLC/GIS) for cocoa land suitability classification (S1–N levels).
4. Build a **web application** (HTML/CSS/JavaScript + Python/PHP backend) providing YSFs with interactive spatial maps and site-specific management recommendations.
5. Evaluate system usability and user satisfaction.

---

## Theoretical Framework

### UTAUT2 (Venkatesh, Thong, & Xu, 2012)

The Unified Theory of Acceptance and Use of Technology 2 (UTAUT2) was selected as the base framework because:
- It was developed specifically for **consumer/voluntary adoption contexts** (analogous to YSF autonomous technology uptake).
- It consistently explains >70% of variance in behavioral intention across diverse technology contexts.
- It integrates the strongest predictors from eight prior technology acceptance models.

### Extensions

| Extension | Rationale |
|-----------|-----------|
| **Trust (TR)** | SPA systems collect and process spatially sensitive farm data; farmers' confidence in system accuracy and data security is a theoretically grounded precondition for adoption. |
| **Compatibility (CP)** | Rogers' (1995) Diffusion of Innovations emphasizes compatibility with existing values and practices; cocoa YSFs exhibit strong attachment to traditional farming routines, making compatibility a critical adoption barrier/enabler. |

---

## Study Design

| Element | Description |
|---------|-------------|
| **Research type** | Quantitative, cross-sectional survey |
| **Population** | Young Smart Farmers (YSF) registered with DoAE, 2024 |
| **Target provinces** | Cocoa-growing provinces across all 6 regions of Thailand |
| **Sample size** | n = 331 (complete responses) |
| **Group 1** | Current cocoa farmers (~150 respondents) |
| **Group 2** | Non-cocoa YSFs interested in cocoa (~181 respondents) |
| **Instrument** | Self-administered questionnaire, 33 items, 5-point Likert scale |
| **Analysis method** | PLS-SEM with PLSc (seminr package, R 4.6.0) |
| **Bootstrap** | 5,000 resamples, seed = 2026, two-tailed, α = 0.05 |

### Sampling — Regions Covered

| Region | Provinces included |
|--------|-------------------|
| North | Chiang Mai, Chiang Rai, Nan, Phayao, Phrae, Mae Hong Son, Lampang, Lamphun, Uttaradit |
| Central | Nakhon Pathom, Phitsanulok, Phetchabun, Phichit, Sukhothai, Lopburi, Phra Nakhon Si Ayutthaya, and others |
| Northeast | Khon Kaen, Nakhon Ratchasima, Udon Thani, Nong Bua Lamphu, and 12 others |
| East | Chanthaburi, Trat |
| West | Kanchanaburi, Tak, Prachuap Khiri Khan, Phetchaburi, Ratchaburi |
| South | Songkhla, Nakhon Si Thammarat, Phatthalung, Ranong, Surat Thani, Krabi, Chumphon, Trang, Phang Nga, Pattani, Narathiwat |

---

## Key Findings (Phase 1)

| Metric | Value |
|--------|-------|
| R² Behavioral Intention | **0.748** |
| R² Use Behavior | **0.729** |
| Hypotheses supported | **7 of 12** |
| Strongest BI predictor | **CP** (β = 0.318) and **HB** (β = 0.344) |
| Dominant UB predictor | **BI** (β = 0.806, f² = 1.005) |

Compatibility with existing farming practices and habitual use of digital tools are the most powerful drivers of spatial precision agriculture adoption among Thai YSFs.

---

## Ethical Approval and IRB Information

| Field | Details |
|-------|---------|
| **Committee** | Khon Kaen University Ethics Committee for Human Research (KKUEC), Panel 3 |
| **Reference No.** | KKU 660201.2.3/1305 |
| **Date of Approval Letter** | 1 April 2026 |
| **Protocol No.** | HE693145 |
| **Decision** | Exemption Determination under Regulation 6.2 (survey procedures) |
| **KKUEC Meeting** | Meeting 9/2569, 26 March 2026, Agenda 3.3.05 |
| **Acting Chairman** | Assoc. Prof. Poranee Sirichote, Panel 3 |
| **Committee Contact** | eckku@kku.ac.th |
| **Center** | Center for Ethics in Human Research, 17th floor, Sor Vor 1 Building, Faculty of Medicine, Khon Kaen University, 123 Mittraphap Road, Khon Kaen 40002, Thailand · Tel: +66-43-366621-3 |

The KKUEC determined that this study meets the criteria of Exemption Determination Regulation 6.2: *"Research that only includes interactions involving educational tests (cognitive, diagnostic, aptitude, achievement), survey procedures, interview procedures, or observation of public behavior."*

The raw survey dataset is not publicly shared in compliance with the informed consent conditions and ethics regulations under which the study was conducted. Researchers requiring access may contact the corresponding author (wirach@kku.ac.th).

---

## References (Key)

- Venkatesh, V., Thong, J. Y. L., & Xu, X. (2012). Consumer acceptance and use of information technology: Extending the unified theory of acceptance and use of technology. *MIS Quarterly*, 36(1), 157–178.
- Hair, J. F., Risher, J. J., Sarstedt, M., & Ringle, C. M. (2019). When to use and how to report results of PLS-SEM. *European Business Review*, 31(1), 2–24.
- Michels, M., Fecke, W., Feil, J.-H., Hasler, M., Lülfs-Baden, F., & Mußhoff, O. (2021). Drone technology in agriculture — Farmers' willingness-to-use and adoption. *Agricultural Economics*, 52(5), 745–762.
- Rogers, E. M. (1995). *Diffusion of innovations* (4th ed.). Free Press.

---

## Repository

All data, analysis code, and results are publicly available at:  
**https://github.com/wirapong/ysf-cocoa-tech-adoption**

---

*Last updated: December 2026*
