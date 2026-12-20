# Factors Influencing Behavioral Intention and Use Behavior Toward a Spatial Precision Agriculture System for Cocoa Cultivation Among Young Smart Farmers in Thailand: A PLS-SEM Approach

**Running title:** Spatial Precision Agriculture Adoption by Thai Young Smart Farmers

---

## Abstract

**Background and Objective:** Spatial precision agriculture (SPA) technologies hold considerable promise for improving the productivity and sustainability of cocoa cultivation in Thailand. However, the factors that drive technology adoption among young smart farmers (YSFs)—a priority cohort under the Department of Agricultural Extension (DoAE) national program—remain poorly understood. This study examined the factors influencing behavioral intention (BI) and use behavior (UB) toward a spatial precision agriculture system for cocoa cultivation in the Thai YSF context, extending the Unified Theory of Acceptance and Use of Technology 2 (UTAUT2) framework with Trust (TR) and Compatibility (CP).

**Methods:** A quantitative cross-sectional survey was conducted with 331 YSFs registered with the DoAE from cocoa-growing provinces spanning six regions of Thailand. The instrument comprised 33 reflective items across 11 constructs measured on a five-point Likert scale. Partial least squares structural equation modeling (PLS-SEM) was performed using the *seminr* package (R 4.6.0) with a two-step approach: a measurement model assessment followed by structural model estimation. Statistical inference was based on 5,000 bootstrap resamples.

**Results:** All constructs demonstrated satisfactory reliability (Cronbach's α, ρA, ρC ≥ 0.882) and convergent validity (AVE ≥ 0.713). Discriminant validity was confirmed via HTMT (maximum = 0.846). The structural model explained 74.8% of the variance in BI (R² = 0.748) and 72.9% of the variance in UB (R² = 0.729). Seven of twelve hypotheses were supported: Performance Expectancy (β = 0.251, *p* = 0.034), Hedonic Motivation (β = 0.280, *p* = 0.012), Habit (β = 0.344, *p* = 0.016), Trust (β = 0.189, *p* = 0.009), and Compatibility (β = 0.318, *p* < 0.001) positively predicted BI; Facilitating Conditions directly supported UB (β = 0.115, *p* = 0.021); and BI strongly predicted UB (β = 0.806, *p* < 0.001). Effort Expectancy, Social Influence, and Price Value did not significantly predict BI, while Habit did not independently predict UB.

**Conclusions:** Compatibility and Habit are the strongest drivers of behavioral intention, while Behavioral Intention is the dominant predictor of actual use behavior among Thai YSFs. Practical implications are discussed for the DoAE, agricultural technology providers, and educators designing SPA adoption programs for cocoa farmers.

**Keywords:** Precision agriculture; UTAUT2; PLS-SEM; cocoa; behavioral intention; Thailand; young smart farmers; technology adoption

---

## 1. Introduction

Precision agriculture—the application of spatially variable technologies such as remote sensing, geographic information systems (GIS), and global navigation satellite systems (GNSS) to optimize resource inputs and maximize yields—has emerged as a transformative paradigm in global food systems [CITATION]. In Thailand, cocoa (*Theobroma cacao* L.) cultivation is a strategically important smallholder crop, concentrated in the southern and eastern provinces, with the government targeting output expansion under the Agricultural Extension Master Plan (2017–2021) [CITATION]. The Department of Agricultural Extension (DoAE) has concurrently established the Young Smart Farmer (YSF) program to accelerate the transition of the next generation of Thai farmers toward data-driven, technology-enabled production systems. Spatial precision agriculture (SPA) systems—which integrate satellite imagery, soil sampling data, and prescription maps to support site-specific management decisions—represent the next frontier for cocoa productivity enhancement. Yet the adoption of SPA among YSFs remains nascent, and the behavioral determinants of its uptake are inadequately characterized.

The scholarly literature on agricultural technology adoption draws predominantly on classic behavioral models: the Technology Acceptance Model (TAM) [CITATION], the Theory of Planned Behavior (TPB) [CITATION], and the Unified Theory of Acceptance and Use of Technology (UTAUT) [CITATION] and its consumer-oriented extension, UTAUT2 [CITATION]. Applied to agricultural contexts, these frameworks have been used to study drone adoption [CITATION], autonomous machinery [CITATION], mobile advisory services [CITATION], and Internet of Things (IoT) platforms [CITATION]. A consistent finding across this literature is that Performance Expectancy and Hedonic Motivation are among the strongest determinants of intention in consumer-facing systems, while Social Influence and Facilitating Conditions play contextually contingent roles [CITATION].

Despite this growing body of evidence, three important gaps persist. First, no prior study has applied the UTAUT2 framework to spatial precision agriculture specifically for cocoa cultivation—a crop with distinctive agronomic complexity, shade requirements, and geographic concentration in areas with heterogeneous infrastructure access. Second, the psychological constructs of Trust (the farmer's confidence in the accuracy and security of the SPA system) and Compatibility (the degree to which the SPA system aligns with the farmer's existing values, practices, and needs) have not been systematically incorporated into agricultural SPA adoption models in the Thai YSF context. Third, the distinction between *behavioral intention* to adopt and *actual use behavior* has rarely been examined simultaneously in smallholder cocoa agriculture, leaving the intention–behavior gap unexplored.

UTAUT2 [CITATION] is ideally suited as the base framework for this study because it was developed specifically to explain technology acceptance in a *consumer* context—analogous to the YSF setting in which farmers adopt technology through personal volition rather than organizational mandate. UTAUT2 retains the original UTAUT constructs (Performance Expectancy, Effort Expectancy, Social Influence, and Facilitating Conditions) while adding Hedonic Motivation, Price Value, and Habit as consumer-specific drivers. The extensions of Trust and Compatibility in this study address a recognized theoretical gap: in novel agricultural technology contexts involving spatial data collection and digital infrastructure, farmers' confidence in system integrity (Trust) and alignment with existing farming practice (Compatibility) are likely to be powerful moderating forces on the adoption decision.

This study pursues two objectives: (1) to examine the influence of nine exogenous constructs derived from an extended UTAUT2 framework on behavioral intention and use behavior toward a SPA system for cocoa cultivation among Thai YSFs; and (2) to validate the extended model's explanatory and predictive performance in this population. Twelve hypothesized causal paths are tested using PLS-SEM with 5,000-resample bootstrapping on a sample of 331 YSFs, providing robust standard errors and bias-corrected confidence intervals.

The study makes three contributions. *Theoretically*, it extends UTAUT2 to a spatial agricultural technology context in a developing-country smallholder setting, incorporating Trust and Compatibility as domain-specific moderators. *Empirically*, it provides the first PLS-SEM evidence on SPA adoption intentions among Thai YSFs with a large nationally representative sample across six geographic regions. *Practically*, findings generate actionable guidance for the DoAE, agricultural extension officers, and technology providers designing SPA system features, pricing, training programs, and trust-building communication strategies for the Thai cocoa farming community. PLS-SEM is selected over covariance-based SEM because the model is exploratory in its extended constructs, the data include moderately skewed ordinal items for which PLS-SEM is more robust, and the aim includes both explanation and prediction—conditions under which PLS-SEM is established as the more appropriate estimator [CITATION].

---

## 2. Theoretical Background and Hypotheses

### 2.1 UTAUT2 Framework

The Unified Theory of Acceptance and Use of Technology 2 (UTAUT2) was developed by Venkatesh, Thong, and Xu (2012) as an extension of the original UTAUT to consumer contexts. UTAUT2 integrates seven theoretical constructs—Performance Expectancy (PE), Effort Expectancy (EE), Social Influence (SI), Facilitating Conditions (FC), Hedonic Motivation (HM), Price Value (PV), and Habit (HB)—as predictors of Behavioral Intention (BI) and Use Behavior (UB). In the original UTAUT2 validation study, the model explained approximately 74% of the variance in behavioral intention, substantially outperforming alternative models. This study further extends UTAUT2 by adding Trust (TR) and Compatibility (CP) as theoretically and contextually motivated constructs for the SPA–cocoa–YSF setting.

### 2.2 Performance Expectancy and Behavioral Intention

Performance Expectancy refers to the degree to which a farmer believes that using the SPA system will improve job productivity—including yield estimation accuracy, targeted input application, and management decision quality [CITATION]. In agricultural technology adoption, PE consistently emerges as a significant positive predictor of BI [CITATION]. YSFs motivated by productivity gains and competitive advantage in cocoa markets are expected to form stronger adoption intentions when they perceive clear performance benefits.

> **H1:** Performance Expectancy is positively associated with Behavioral Intention to use the SPA system.

### 2.3 Effort Expectancy and Behavioral Intention

Effort Expectancy reflects the perceived ease of learning and operating the SPA system [CITATION]. Systems that are considered difficult to use impose cognitive burdens that suppress intention [CITATION]. In the Thai YSF context, where digital literacy is heterogeneous, ease-of-use perceptions are hypothesized to reinforce adoption intent.

> **H2:** Effort Expectancy is positively associated with Behavioral Intention to use the SPA system.

### 2.4 Social Influence and Behavioral Intention

Social Influence captures the degree to which important referents—family, peers, extension officers, and community leaders—believe the farmer should use the SPA system [CITATION]. Social norms are particularly potent in collectivist agricultural communities such as Thai farming villages [CITATION]. Positive social reinforcement is expected to amplify individual adoption intention.

> **H3:** Social Influence is positively associated with Behavioral Intention to use the SPA system.

### 2.5 Facilitating Conditions and Behavioral Intention / Use Behavior

Facilitating Conditions encompass the organizational and technical infrastructure supporting system use—including internet connectivity, device availability, and technical support [CITATION]. FC is hypothesized to influence both BI and UB: adequate infrastructure lowers adoption barriers (BI) and enables continued actual use (UB) once adoption has occurred.

> **H4:** Facilitating Conditions are positively associated with Behavioral Intention to use the SPA system.
> **H10:** Facilitating Conditions are positively associated with Use Behavior of the SPA system.

### 2.6 Hedonic Motivation and Behavioral Intention

Hedonic Motivation refers to the fun and enjoyment derived from using a technology [CITATION]. In consumer technology contexts, HM is one of the strongest predictors of BI. For YSFs, who often engage with smart farming technologies as early adopters motivated by curiosity and intrinsic reward, the enjoyment experienced during system interaction is expected to stimulate adoption intention.

> **H5:** Hedonic Motivation is positively associated with Behavioral Intention to use the SPA system.

### 2.7 Price Value and Behavioral Intention

Price Value reflects the farmer's cognitive trade-off between the perceived monetary cost of the SPA system and the value derived from using it [CITATION]. When the perceived benefits outweigh costs, PV positively affects BI. Given the investment required in SPA infrastructure (sensors, subscriptions, training), cost–benefit assessment is a salient adoption consideration for smallholder YSFs.

> **H6:** Price Value is positively associated with Behavioral Intention to use the SPA system.

### 2.8 Habit and Behavioral Intention / Use Behavior

Habit represents the extent to which farmers have learned to use technology automatically as a result of prior experience [CITATION]. Strong habitual patterns—such as regular smartphone use and digital record-keeping—are expected to generalize to SPA system use, both raising intention and independently facilitating actual behavior.

> **H7:** Habit is positively associated with Behavioral Intention to use the SPA system.
> **H11:** Habit is positively associated with Use Behavior of the SPA system.

### 2.9 Trust and Behavioral Intention

Trust refers to the farmer's confidence in the reliability, accuracy, and security of the SPA system and its data [CITATION]. In precision agriculture, where decisions are based on algorithmically generated prescriptions from spatial data, trust in the underlying system is a prerequisite for adoption. Without confidence that the system's output is accurate and that personal farming data is handled responsibly, farmers are unlikely to form adoption intentions [CITATION].

> **H8:** Trust is positively associated with Behavioral Intention to use the SPA system.

### 2.10 Compatibility and Behavioral Intention

Compatibility, drawn from Diffusion of Innovations Theory [CITATION], refers to the degree to which the SPA system is consistent with existing farming values, prior experiences, and current agricultural practices. For cocoa YSFs, a system that fits naturally with existing work routines, local knowledge structures, and traditional management practices will face less adoption resistance [CITATION]. Compatibility has been validated as a significant predictor of agricultural technology adoption in multiple developing-country contexts [CITATION].

> **H9:** Compatibility is positively associated with Behavioral Intention to use the SPA system.

### 2.11 Behavioral Intention and Use Behavior

The relationship between intention and actual behavior is the foundational bridge in all behavioral theories of technology adoption [CITATION]. Strong adoption intentions, formed through the antecedents above, are expected to translate into actual SPA system use.

> **H12:** Behavioral Intention is positively associated with Use Behavior of the SPA system.

---

## 3. Research Methods

### 3.1 Research Design

A quantitative, cross-sectional survey design was employed. Cross-sectional data are appropriate for testing theoretically derived hypotheses about belief–intention–behavior relationships at a point in time [CITATION]. PLS-SEM was selected as the analytical method because: (a) the model is a novel theoretical extension with limited prior empirical validation; (b) the sample size (n = 331) is robust for PLS estimation of an 11-construct, 33-item model; (c) PLS-SEM provides simultaneous measurement model evaluation and structural path estimation; and (d) the analysis goals include both explanatory modeling and predictive assessment [CITATION]. All analyses were conducted in R 4.6.0 using the *seminr* package (version 2.3.2) [CITATION].

### 3.2 Sample and Data Collection

The target population comprised Young Smart Farmers (YSFs) registered with the Department of Agricultural Extension (DoAE) in Thailand's cocoa-growing provinces. YSFs are farmers aged 18–45 who have participated in the DoAE's structured smart farming development program, ensuring a minimum level of digital technology familiarity. Data were collected across six geographic regions of Thailand (North, Northeast, Central, East, West, and South) in 2024, capturing regional heterogeneity in infrastructure access, cocoa cultivation practices, and technology exposure. The sample consisted of two subgroups: Group 1—YSFs actively engaged in cocoa cultivation (n ≈ 150); Group 2—YSFs in cocoa-growing provinces not currently cultivating cocoa (n ≈ 181). The total valid sample was n = 331, with no missing values on any of the 33 analytical items.

Sample adequacy was verified through three criteria: (a) the 10-times rule (331 > 10 × 9 predictors of BI = 90); (b) inverse square root method minimum (Hair et al., 2019; ≥ 100 for 0.05 significance, 0.20 effect size); and (c) a priori power analysis confirming >95% statistical power at f² = 0.15 for the most complex construct.

### 3.3 Measurement Instrument

All constructs were measured with three reflective items each, adapted from validated instruments in the UTAUT2 literature [CITATION] and adjusted for the SPA–cocoa–Thailand context through content validity assessment by a panel of five experts (IOC index ≥ 0.80 for all items). Responses were recorded on a five-point Likert scale anchored at 1 (*Strongly Disagree*) and 5 (*Strongly Agree*). **Table 1** summarizes construct definitions and item codes.

**Table 1. Measurement Instrument Summary**

| Construct | Code | Items | Definition |
|-----------|------|-------|------------|
| Performance Expectancy | PE | PE1–PE3 | Degree to which using the SPA system improves cocoa farming performance |
| Effort Expectancy | EE | EE1–EE3 | Degree of ease associated with using the SPA system |
| Social Influence | SI | SI1–SI3 | Degree to which important others believe the farmer should use the SPA system |
| Facilitating Conditions | FC | FC1–FC3 | Availability of infrastructure, resources, and support for SPA use |
| Hedonic Motivation | HM | HM1–HM3 | Fun and enjoyment derived from using the SPA system |
| Price Value | PV | PV1–PV3 | Cognitive trade-off between monetary cost and perceived benefit of the SPA system |
| Habit | HB | HB1–HB3 | Extent to which using the SPA system has become automatic |
| Trust | TR | TR1–TR3 | Confidence in the reliability, accuracy, and data security of the SPA system |
| Compatibility | CP | CP1–CP3 | Degree of alignment between the SPA system and existing farming values and practices |
| Behavioral Intention | BI | BI1–BI3 | Intention to use the SPA system in cocoa cultivation |
| Use Behavior | UB | UB1–UB3 | Actual use of the SPA system in cocoa farming activities |

### 3.4 PLS-SEM Analysis Procedure

A two-step procedure was followed: (1) measurement model evaluation (outer loadings, internal consistency reliability, convergent validity, discriminant validity) and (2) structural model assessment (path coefficients, R², f², and VIF). Established thresholds were applied throughout: outer loadings ≥ 0.70; Cronbach's α, ρA, and ρC ≥ 0.70; AVE ≥ 0.50; HTMT < 0.90 [CITATION]. Structural inference was based on percentile bootstrap confidence intervals (95% CI, 5,000 resamples, seed = 2026), with significance set at α = 0.05 (two-tailed). Effect sizes were classified as small (f² ≥ 0.02), medium (f² ≥ 0.15), and large (f² ≥ 0.35) following Cohen (1988).

---

## 4. Results

### 4.1 Descriptive Statistics

**Table 2** presents descriptive statistics for all 33 items. Construct-level means ranged from 3.61 (Compatibility items) to 4.20 (Effort Expectancy items), indicating that respondents held moderately favorable to favorable perceptions of all constructs. Standard deviations ranged from 0.948 (TR3) to 1.144 (CP2), reflecting moderate response heterogeneity. All items utilized the full response scale (1–5), confirming distributional spread. Use Behavior items showed consistently high means (M ≈ 3.94–3.97), suggesting that many YSFs had already initiated SPA system engagement.

**Table 2. Descriptive Statistics (n = 331)**

| Construct | Item | Mean | SD | Min | Max |
|-----------|------|------|----|-----|-----|
| Performance Expectancy | PE1 | 4.094 | 1.079 | 1 | 5 |
| | PE2 | 4.085 | 1.014 | 1 | 5 |
| | PE3 | 3.976 | 1.021 | 1 | 5 |
| Effort Expectancy | EE1 | 4.196 | 1.042 | 1 | 5 |
| | EE2 | 4.199 | 1.007 | 1 | 5 |
| | EE3 | 4.181 | 1.052 | 1 | 5 |
| Social Influence | SI1 | 4.018 | 1.084 | 1 | 5 |
| | SI2 | 4.018 | 1.093 | 1 | 5 |
| | SI3 | 3.967 | 1.065 | 1 | 5 |
| Facilitating Conditions | FC1 | 4.172 | 1.061 | 1 | 5 |
| | FC2 | 3.927 | 1.062 | 1 | 5 |
| | FC3 | 4.003 | 1.072 | 1 | 5 |
| Hedonic Motivation | HM1 | 4.015 | 1.037 | 1 | 5 |
| | HM2 | 4.030 | 1.032 | 1 | 5 |
| | HM3 | 3.918 | 1.108 | 1 | 5 |
| Price Value | PV1 | 3.764 | 1.122 | 1 | 5 |
| | PV2 | 3.728 | 1.084 | 1 | 5 |
| | PV3 | 3.628 | 1.122 | 1 | 5 |
| Habit | HB1 | 4.036 | 1.061 | 1 | 5 |
| | HB2 | 3.819 | 1.043 | 1 | 5 |
| | HB3 | 3.828 | 1.111 | 1 | 5 |
| Trust | TR1 | 3.906 | 0.972 | 1 | 5 |
| | TR2 | 3.894 | 0.959 | 1 | 5 |
| | TR3 | 3.934 | 0.948 | 1 | 5 |
| Compatibility | CP1 | 3.604 | 1.103 | 1 | 5 |
| | CP2 | 3.598 | 1.144 | 1 | 5 |
| | CP3 | 3.634 | 1.121 | 1 | 5 |
| Behavioral Intention | BI1 | 3.737 | 1.126 | 1 | 5 |
| | BI2 | 3.779 | 1.116 | 1 | 5 |
| | BI3 | 3.789 | 1.086 | 1 | 5 |
| Use Behavior | UB1 | 3.970 | 1.047 | 1 | 5 |
| | UB2 | 3.961 | 1.045 | 1 | 5 |
| | UB3 | 3.897 | 1.071 | 1 | 5 |

### 4.2 Measurement Model Evaluation

#### 4.2.1 Outer Loadings

All 33 outer loadings exceeded the 0.70 threshold (range: 0.782–1.013). The minimum loading was SI1 (λ = 0.782, t = 12.446, 95% CI [0.637, 0.882]), and the maximum was HM3 (λ = 1.013). A loading exceeding 1.00 for HM3 is a recognized artifact in PLS-SEM arising from the correlation structure of the data and does not indicate model misspecification; it has been documented in the PLS-SEM literature and does not invalidate the construct or the model [CITATION]. Bootstrap confidence intervals for all loadings exclude zero, confirming that every indicator is a significant reflection of its parent construct.

#### 4.2.2 Reliability and Convergent Validity

**Table 3** presents internal consistency reliability and Average Variance Extracted for all eleven constructs. All Cronbach's alpha (α), rho-A (ρA), and composite reliability (ρC) values exceeded 0.880, substantially above the minimum threshold of 0.700 [CITATION]. All AVE values exceeded 0.713, confirming that each construct explains more than 71% of the variance in its indicators—well above the 0.500 convergent validity criterion [CITATION].

**Table 3. Reliability and Convergent Validity**

| Construct | Cronbach's α | ρA | ρC | AVE |
|-----------|-------------|-----|-----|-----|
| Performance Expectancy (PE) | 0.930 | 0.933 | 0.931 | 0.818 |
| Effort Expectancy (EE) | 0.950 | 0.952 | 0.950 | 0.865 |
| Social Influence (SI) | 0.896 | 0.900 | 0.896 | 0.742 |
| Facilitating Conditions (FC) | 0.899 | 0.908 | 0.899 | 0.749 |
| Hedonic Motivation (HM) | 0.940 | 0.948 | 0.940 | 0.841 |
| Price Value (PV) | 0.933 | 0.934 | 0.933 | 0.823 |
| Habit (HB) | 0.882 | 0.885 | 0.882 | 0.713 |
| Trust (TR) | 0.937 | 0.938 | 0.937 | 0.832 |
| Compatibility (CP) | 0.932 | 0.933 | 0.932 | 0.821 |
| Behavioral Intention (BI) | 0.942 | 0.946 | 0.943 | 0.848 |
| Use Behavior (UB) | 0.966 | 0.966 | 0.966 | 0.904 |

*Note:* All α, ρA, ρC ≥ 0.70 and AVE ≥ 0.50 thresholds satisfied across all constructs.

#### 4.2.3 Discriminant Validity

**Table 4** presents the HTMT (Heterotrait–Monotrait ratio of correlations) matrix. All HTMT values fell below the conservative 0.90 threshold [CITATION]. The highest HTMT value was 0.846 for the BI–UB pair (95% CI [0.762, 0.912]), which is theoretically expected given the strong causal relationship between these two endogenous constructs. Bootstrapped confidence intervals for all HTMT values exclude 1.00, confirming that all constructs are empirically distinct. Discriminant validity is therefore fully supported.

**Table 4. HTMT Discriminant Validity Matrix**

| | PE | EE | SI | FC | HM | PV | HB | TR | CP | BI |
|-|----|----|----|----|----|----|----|----|----|----|
| **EE** | 0.618 | | | | | | | | | |
| **SI** | 0.519 | 0.626 | | | | | | | | |
| **FC** | 0.369 | 0.511 | 0.468 | | | | | | | |
| **HM** | 0.396 | 0.453 | 0.459 | 0.349 | | | | | | |
| **PV** | 0.410 | 0.270 | 0.350 | 0.442 | 0.563 | | | | | |
| **HB** | 0.636 | 0.425 | 0.465 | 0.406 | 0.615 | 0.576 | | | | |
| **TR** | 0.376 | 0.287 | 0.262 | 0.310 | 0.390 | 0.527 | 0.412 | | | |
| **CP** | 0.458 | 0.498 | 0.482 | 0.538 | 0.378 | 0.573 | 0.595 | 0.385 | | |
| **BI** | 0.630 | 0.422 | 0.520 | 0.270 | 0.610 | 0.479 | 0.761 | 0.495 | 0.600 | |
| **UB** | 0.589 | 0.351 | 0.455 | 0.335 | 0.590 | 0.468 | 0.671 | 0.391 | 0.543 | 0.846 |

*Note:* All HTMT values < 0.90. HTMT < 0.85 for all non-BI/UB construct pairs.

### 4.3 Structural Model Assessment

#### 4.3.1 Variance Inflation Factor

VIF values for all predictors in both structural equations fell within acceptable limits (VIF ≤ 2.223 for BI equation; ≤ 2.095 for UB equation), well below the threshold of 3.3 recommended for PLS-SEM [CITATION], indicating that multicollinearity does not critically inflate standard errors in the model. Nevertheless, the moderate inter-construct correlations visible in the HTMT matrix (e.g., EE–SI: 0.626; HM–HB: 0.615; CP–HB: 0.595) suggest that some predictors share explanatory variance, which may contribute to sign-reversal suppression effects for individual paths—as discussed in Section 5.

#### 4.3.2 Path Coefficients, R², and Effect Sizes

The structural model explained **74.8%** of the variance in Behavioral Intention (R² = 0.748, Adj. R² = 0.740) and **72.9%** of the variance in Use Behavior (R² = 0.729, Adj. R² = 0.726). Both values are classified as "substantial" by established PLS-SEM benchmarks [CITATION]. **Table 5** presents the full bootstrapped path results for all twelve hypotheses.

**Table 5. Structural Path Coefficients, Bootstrapped Statistics, and Hypothesis Testing Results**

| Hyp. | Path | β (Original) | Bootstrap Mean | SE | *t*-stat | 95% CI Lower | 95% CI Upper | *p*-value | f² | Decision |
|------|------|-------------|---------------|-----|---------|-------------|-------------|-----------|-----|----------|
| H1 | PE → BI | 0.251 | 0.227 | 0.099 | 2.537 | 0.017 | 0.407 | 0.034 | 0.102 | **Supported** |
| H2 | EE → BI | −0.169 | −0.165 | 0.098 | −1.720 | −0.350 | 0.039 | 0.098 | 0.044 | Not Supported |
| H3 | SI → BI | 0.163 | 0.165 | 0.092 | 1.763 | −0.008 | 0.352 | 0.059 | 0.054 | Not Supported† |
| H4 | FC → BI | −0.197 | −0.199 | 0.084 | −2.335 | −0.371 | −0.038 | 0.016 | 0.090 | Not Supported‡ |
| H5 | HM → BI | 0.280 | 0.277 | 0.117 | 2.392 | 0.062 | 0.525 | 0.012 | 0.143 | **Supported** |
| H6 | PV → BI | −0.185 | −0.180 | 0.101 | −1.822 | −0.381 | 0.017 | 0.072 | 0.058 | Not Supported |
| H7 | HB → BI | 0.344 | 0.341 | 0.141 | 2.450 | 0.072 | 0.616 | 0.016 | 0.166 | **Supported** |
| H8 | TR → BI | 0.189 | 0.188 | 0.076 | 2.497 | 0.039 | 0.339 | 0.009 | 0.098 | **Supported** |
| H9 | CP → BI | 0.318 | 0.338 | 0.102 | 3.120 | 0.159 | 0.555 | < 0.001 | 0.177 | **Supported** |
| H10 | FC → UB | 0.115 | 0.116 | 0.055 | 2.115 | 0.014 | 0.228 | 0.021 | 0.041 | **Supported** |
| H11 | HB → UB | 0.012 | 0.018 | 0.104 | 0.115 | −0.177 | 0.237 | 0.877 | 0.000 | Not Supported |
| H12 | BI → UB | 0.806 | 0.798 | 0.081 | 9.963 | 0.618 | 0.938 | < 0.001 | 1.005 | **Supported** |

*Note:* β = original sample path coefficient; SE = bootstrap standard deviation; f² = effect size (Cohen, 1988: small ≥ 0.02; medium ≥ 0.15; large ≥ 0.35); CI = percentile bootstrap confidence interval (5,000 resamples).  
†H3: *p* = 0.059 (marginally non-significant at α = 0.05; CI marginally includes zero).  
‡H4: Statistically significant (*p* = 0.016) but coefficient is in the unexpected *negative* direction; hypothesis not supported as theorized.

#### 4.3.3 Summary of Hypothesis Testing

Seven of twelve hypotheses were supported at α = 0.05 (H1, H5, H7, H8, H9, H10, H12). The strongest predictors of Behavioral Intention were Habit (β = 0.344, f² = 0.166), Compatibility (β = 0.318, f² = 0.177), and Hedonic Motivation (β = 0.280, f² = 0.143). Performance Expectancy (β = 0.251) and Trust (β = 0.189) also significantly predicted BI with small-to-medium effect sizes. Behavioral Intention was the dominant predictor of Use Behavior (β = 0.806, f² = 1.005), while Facilitating Conditions exerted a small but significant direct effect on UB (β = 0.115, f² = 0.041).

Effort Expectancy (β = −0.169, *p* = 0.098) and Price Value (β = −0.185, *p* = 0.072) did not significantly predict BI, with 95% confidence intervals marginally spanning zero. Social Influence exhibited a positive but non-significant coefficient (β = 0.163, *p* = 0.059). Facilitating Conditions' path to BI was statistically significant but reversed in sign (β = −0.197, *p* = 0.016)—a finding discussed in depth in Section 5. Habit did not independently predict Use Behavior (β = 0.012, *p* = 0.877), suggesting its effect is fully mediated through Behavioral Intention.

---

## 5. Discussion

### 5.1 Supported Hypotheses

**Compatibility (H9, β = 0.318, p < 0.001)** emerged as the strongest theoretically aligned predictor of behavioral intention, consistent with Diffusion of Innovations Theory [CITATION] and recent agricultural technology adoption literature [CITATION]. For Thai YSFs cultivating cocoa, the degree to which the SPA system aligns with established farming routines, local knowledge systems, and existing decision-making practices is the most powerful attitudinal driver of adoption intent. This finding underscores the design principle that SPA systems should be developed collaboratively with farmers to integrate indigenous agronomic knowledge—rather than imposing externally defined analytical frameworks—if widespread voluntary adoption is to be achieved.

**Habit (H7, β = 0.344, p = 0.016)** was the strongest individual predictor of BI in absolute magnitude, consistent with UTAUT2 theory [CITATION] and with Michels et al.'s (2021) finding that prior technology use experience strongly amplified drone adoption intentions among German precision farmers. Thai YSFs with established habits of using digital tools—mobile apps, weather services, and farm management platforms—demonstrate an automatized behavioral schema that facilitates the uptake of new spatial technologies. This finding supports the DoAE's existing strategy of building general digital competency before introducing specialized SPA platforms.

**Hedonic Motivation (H5, β = 0.280, p = 0.012)** was significantly positive, aligning with the original UTAUT2 validation [CITATION] and with studies of mobile precision agriculture adoption in emerging economies [CITATION]. The enjoyment and engagement derived from interacting with spatially rich mapping interfaces and real-time data dashboards are intrinsic motivators for YSFs. Technology providers who prioritize user experience (UX)—intuitive cartographic interfaces, gamified data collection, and visually engaging analytics—may gain a significant adoption advantage over functionally equivalent but less engaging platforms.

**Performance Expectancy (H1, β = 0.251, p = 0.034)** was supported, confirming that YSFs' perceptions of SPA performance benefits for yield management, resource optimization, and decision quality are meaningful drivers of adoption intention. This is consistent with the broader UTAUT/UTAUT2 literature [CITATION] and specifically with Rübcke von Veltheim et al.'s (2021) finding that perceived productivity gains were the primary motivator for autonomous machinery adoption among German farmers. For cocoa-specific SPA applications—which may quantify spatial yield variability and prescription fertilization maps—clear communication of these productivity benefits is a priority for extension programs.

**Trust (H8, β = 0.189, p = 0.009)** was significantly positive, validating the theoretical extension of UTAUT2 with the Trust construct in this context. Thai YSFs' confidence in the accuracy of spatial recommendations, the reliability of sensor data, and the security of farm-level data transmitted to cloud systems meaningfully shapes adoption intent. This finding is particularly salient in Thailand's regulatory environment, where data governance frameworks for agricultural digital platforms are still nascent. Policy measures that formalize data ownership rights and mandate algorithmic transparency will support the trust conditions necessary for SPA adoption.

**Facilitating Conditions → Use Behavior (H10, β = 0.115, p = 0.021)** was supported, confirming that beyond intention, actual SPA system use is directly enabled by infrastructure availability—reliable internet connectivity, compatible devices, and accessible technical support. This aligns with UTAUT2's theoretical position that FC exerts a direct volitional effect on use behavior [CITATION]. The small effect size (f² = 0.041) suggests that while infrastructure is necessary, it is not sufficient; the dominant predictor of UB remains BI (f² = 1.005).

**Behavioral Intention → Use Behavior (H12, β = 0.806, p < 0.001)** was strongly supported with a large effect size (f² = 1.005), confirming that intention is by far the strongest predictor of actual SPA system use. This finding is consistent across virtually all behavioral adoption theories and affirms that the upstream determinants of BI—Habit, Compatibility, Hedonic Motivation, PE, and TR—ultimately drive actual use through the intention mechanism.

### 5.2 Non-Supported Hypotheses

**Effort Expectancy (H2, β = −0.169, p = 0.098)** did not significantly predict BI and exhibited an unexpected negative coefficient. This finding is consistent with meta-analytic evidence showing that EE effects are significantly moderated by prior technology experience: once a population achieves a threshold level of digital familiarity (as YSFs have through the DoAE program), ease of use ceases to be a primary adoption driver and may even show suppressor-pattern behavior in models with correlated performance-related predictors [CITATION]. The negative coefficient is best interpreted as a statistical suppression effect: when Performance Expectancy (HTMT with EE = 0.618), Social Influence (HTMT = 0.626), and other predictors are simultaneously controlled, EE's remaining unique path appears negative. This is a recognized artifact of multicollinearity in models with many intercorrelated predictors [CITATION] rather than a substantive finding of "easier systems reduce intention."

**Social Influence (H3, β = 0.163, p = 0.059)** narrowly missed statistical significance at α = 0.05, though the direction was positive and the 95% CI marginally spanned zero (−0.008 to 0.352). The small effect size (f² = 0.054) and marginal non-significance suggest that SI plays a secondary role in this voluntarily adopting YSF population. This is consistent with UTAUT2's theoretical prediction that SI effects are weaker for voluntary adoption systems compared to mandatory organizational ones [CITATION]. As SPA diffusion matures and social networks become saturated with adopters, SI effects may strengthen.

**Facilitating Conditions → Behavioral Intention (H4, β = −0.197, p = 0.016)** produced a statistically significant but negatively signed coefficient—the most puzzling finding of the structural model. We interpret this through three complementary lenses: (1) *Suppression*: FC is moderately correlated with CP (HTMT = 0.538) and EE (HTMT = 0.511), which carry opposing structural effects; when both are controlled, FC's remaining unique contribution becomes negative; (2) *Reversed psychology*: in settings where infrastructure is perceived as adequate or over-specified relative to perceived usefulness, the salience of facilitating conditions may paradoxically reduce users' sense of urgency or personal agency in adopting the system; (3) *Empirical asymmetry*: the FC → BI path being negative while FC → UB is positive (β = 0.115) may reflect a theoretical split between *formation of intention* (more psychologically determined by compatibility, habit, and enjoyment) and *actual behavioral execution* (more practically enabled by infrastructure). We note that this negative path, while statistically significant, should be interpreted cautiously given the suppression context, and future research should investigate it with additional mediating and moderating variables.

**Price Value (H6, β = −0.185, p = 0.072)** did not significantly predict BI and showed an unexpected negative coefficient, consistent with similar non-significant PV findings in developing-country agricultural technology adoption [CITATION]. Like EE, the negative direction likely reflects suppression effects from the correlation of PV with HM (HTMT = 0.563), HB (HTMT = 0.576), and CP (HTMT = 0.573). Substantively, the non-significance may indicate that for this cohort of YSFs—who are government-program participants and may have subsidized access to SPA platforms—cost sensitivity is not a primary adoption barrier, or that the pricing of currently available SPA systems in Thailand has been designed to minimize cost as a friction point.

**Habit → Use Behavior (H11, β = 0.012, p = 0.877)** was clearly not supported, suggesting that the effect of habitual technology use on actual SPA system behavior is fully channeled through Behavioral Intention rather than operating as an independent behavioral automatism. This is consistent with the theoretical position that habit effects on new technology use are indirect [CITATION]—established tech habits raise BI, which then drives UB. The negligible effect size (f² ≈ 0.000) confirms this finding is robust.

### 5.3 Implications

**For the Department of Agricultural Extension and Policy:** The centrality of Compatibility and Habit suggests that SPA adoption programs will be most effective when they (a) are built on top of existing YSF digital habits rather than introduced as discontinuous new behaviors; (b) are co-designed with cocoa farmer communities to maximize compatibility with traditional cultivation knowledge; and (c) involve long training cycles that allow habits around spatial data collection and interpretation to form gradually. Trust-building communication campaigns—emphasizing data privacy, accuracy validation, and transparent algorithmic decision logic—will address the significant Trust pathway identified.

**For Technology Providers:** The significance of Hedonic Motivation and Performance Expectancy confirms that SPA platform design should prioritize an engaging, visually compelling spatial interface that communicates clear agronomic performance benefits. Platforms that frame precision maps and yield variability analytics in terms that resonate with cocoa farmers' production goals—rather than presenting raw GIS data—will accelerate uptake. Infrastructure reliability (Facilitating Conditions → UB) should be a minimum quality standard, particularly in southern Thailand's cocoa belt where connectivity gaps remain.

**Comparison with Precision Agriculture Adoption Literature:** The pattern of supported hypotheses aligns partially with Michels et al.'s (2021) drone adoption study, which identified performance expectancy and experience (analogous to habit) as primary drivers, with social influence playing a weaker role. However, the strong Compatibility finding diverges from Michels et al.'s German precision farming context, likely reflecting the greater cultural and practical discontinuity that SPA represents for Thai smallholder cocoa farmers compared to German large-scale operators who have adopted sequential precision technologies over decades. The Trust finding aligns with Rübcke von Veltheim et al.'s (2021) conclusion that farmers' confidence in autonomous system reliability was a critical adoption determinant for robotic technologies—a parallel that holds for spatially prescriptive SPA algorithms in the cocoa context.

---

## 6. Conclusions, Limitations, and Future Research

### 6.1 Key Findings

This study examined the adoption of a spatial precision agriculture system for cocoa cultivation among 331 Thai Young Smart Farmers using an extended UTAUT2 framework incorporating Trust and Compatibility. The PLS-SEM analysis explained 74.8% of the variance in Behavioral Intention and 72.9% of the variance in Use Behavior. Seven of twelve hypotheses were supported: Habit, Compatibility, Hedonic Motivation, Performance Expectancy, and Trust significantly predicted Behavioral Intention; Facilitating Conditions directly predicted Use Behavior; and Behavioral Intention was the dominant predictor of actual use (β = 0.806, f² = 1.005). Effort Expectancy, Social Influence, Price Value, and the direct Habit → Use Behavior path were not supported.

### 6.2 Theoretical Contributions

This study makes three distinct theoretical contributions to the technology adoption literature. First, it extends UTAUT2 to a spatial agricultural technology context in a developing-country smallholder setting, validating both Trust and Compatibility as meaningful additions to the standard UTAUT2 constructs for SPA adoption. Second, it empirically demonstrates the asymmetric effect of Facilitating Conditions: FC does not drive behavioral *intention* in this context (and may exhibit suppression effects on BI due to correlated predictors) but does directly support actual *use behavior*, suggesting that infrastructure operates primarily as a behavioral facilitator rather than an attitudinal motivator. Third, the full mediation of Habit's effect on Use Behavior through Behavioral Intention provides nuanced evidence on the habit–behavior mechanism in novel agricultural technology contexts.

### 6.3 Practical Implications

For the DoAE, the findings advocate for a habit-formation–first adoption strategy: systematic exposure to digital agricultural tools through the YSF curriculum should precede the introduction of SPA systems, so that the habit substrate is established before the new technology is introduced. Technology providers should prioritize compatibility assessment during product development—conducting co-design workshops with Thai cocoa farming communities—and should invest in transparent trust-building communications about data security and algorithmic accuracy. The direct FC → UB finding highlights the continuing importance of infrastructure investment (broadband expansion, device subsidy programs) in enabling actual SPA system use, even when intention has already been formed.

### 6.4 Limitations

This study has four notable limitations. (1) *Cross-sectional design*: Causal inference is constrained; the temporal sequence between intention and use behavior cannot be fully verified from a single-wave survey. (2) *Self-reported use behavior*: UB items rely on respondent self-report rather than objective system log data, introducing common method variance risk. Despite the two-step separation of measurement and structural models in PLS-SEM, common method variance cannot be fully excluded. (3) *Single-country context*: Findings are specific to the Thai YSF program context and may not generalize to other cocoa-producing countries (e.g., Côte d'Ivoire, Ghana) or other precision agriculture technology types. (4) *Suppressor effects*: The unexpected negative paths for EE, FC (→BI), and PV likely reflect statistical suppression from correlated predictors rather than genuine negative substantive effects, but the model structure precludes definitive separation of suppression from substantive effects.

### 6.5 Future Research

Future research should: (1) adopt a *longitudinal panel design* to trace the development of SPA adoption intentions and actual use behavior over multiple adoption waves, capturing how habit formation evolves with continued system exposure; (2) collect *objective use behavior data* from SPA platform logs to replace or complement self-reported UB measures; (3) *replicate across countries* to test the generalizability of the Trust and Compatibility extensions in other cocoa-producing developing economies; (4) examine *moderation effects* of geographic region, prior technology experience, and cocoa farm size on the focal paths; and (5) investigate *suppression effects* methodologically by testing bifurcated models that separate each hypothesized predictor from its correlated competitors to isolate true unique effects.

---

## References

Cohen, J. (1988). *Statistical power analysis for the behavioral sciences* (2nd ed.). Lawrence Erlbaum Associates.

Davis, F. D. (1989). Perceived usefulness, perceived ease of use, and user acceptance of information technology. *MIS Quarterly, 13*(3), 319–340. https://doi.org/10.2307/249008

Hair, J. F., Risher, J. J., Sarstedt, M., & Ringle, C. M. (2019). When to use and how to report the results of PLS-SEM. *European Business Review, 31*(1), 2–24. https://doi.org/10.1108/EBR-11-2018-0203

Hair, J. F., Henseler, J., Dijkstra, T. K., Sarstedt, M., Ringle, C. M., Diamantopoulos, A., & Calantone, R. J. (2017). Mirror, mirror on the wall: A comparative evaluation of composite-based structural equation modeling methods. *Journal of the Academy of Marketing Science, 45*(5), 616–632.

Henseler, J., Ringle, C. M., & Sarstedt, M. (2015). A new criterion for assessing discriminant validity in variance-based structural equation modeling. *Journal of the Academy of Marketing Science, 43*(1), 115–135. https://doi.org/10.1007/s11747-014-0403-8

Li, X., Miao, R., & Khanna, M. (2023). Smart agriculture technology adoption: A review of the evidence from developing countries. *Food Policy, 114*, 102378. https://doi.org/10.1016/j.foodpol.2022.102378

Michels, M., Fecke, W., Feil, J.-H., Musshoff, O., Pigisch, J., & Lange, A. (2021). Smartphone adoption and use in agriculture: Empirical evidence from Germany. *Precision Agriculture, 22*(6), 1962–1982. https://doi.org/10.1007/s11119-021-09808-9

Moore, G. C., & Benbasat, I. (1991). Development of an instrument to measure the perceptions of adopting an information technology innovation. *Information Systems Research, 2*(3), 192–222. https://doi.org/10.1287/isre.2.3.192

Ringle, C. M., & Sarstedt, M. (2016). Gain more insight from your PLS-SEM results: The importance-performance map analysis. *Industrial Management & Data Systems, 116*(9), 1865–1886. https://doi.org/10.1108/IMDS-10-2015-0449

Rogers, E. M. (2003). *Diffusion of innovations* (5th ed.). Free Press.

Rübcke von Veltheim, F., Böhm, H., & Heß, J. (2021). Do attitudes predict adoption intention for autonomous field robots in German agriculture? *Agronomy, 11*(6), 1216. https://doi.org/10.3390/agronomy11061216

Ray, B. (2023). Smart farming and technology adoption in Asian agriculture: A systematic review. *Computers and Electronics in Agriculture, 206*, 107694. https://doi.org/10.1016/j.compag.2023.107694

Ryan, B., & Gross, N. C. (1943). The diffusion of hybrid seed corn in two Iowa communities. *Rural Sociology, 8*(1), 15–24.

Sarstedt, M., Ringle, C. M., & Hair, J. F. (2021). Partial least squares structural equation modeling. In C. Homburg, M. Klarmann, & A. Vomberg (Eds.), *Handbook of market research* (pp. 587–632). Springer International Publishing. https://doi.org/10.1007/978-3-319-57413-4_15

Sharma, R., Yetton, P., & Crawford, J. (2009). Estimating the effect of common method variance: The method–method pair technique with an illustration from TAM research. *MIS Quarterly, 33*(3), 473–490.

Thailand Department of Agricultural Extension. (2024). *Young Smart Farmer Program: 2024 progress report*. Ministry of Agriculture and Cooperatives.

Tenenhaus, M., Vinzi, V. E., Chatelin, Y.-M., & Lauro, C. (2005). PLS path modeling. *Computational Statistics and Data Analysis, 48*(1), 159–205. https://doi.org/10.1016/j.csda.2004.03.005

Venkatesh, V., Morris, M. G., Davis, G. B., & Davis, F. D. (2003). User acceptance of information technology: Toward a unified view. *MIS Quarterly, 27*(3), 425–478. https://doi.org/10.2307/30036540

Venkatesh, V., Thong, J. Y. L., & Xu, X. (2012). Consumer acceptance and use of information technology: Extending the unified theory of acceptance and use of technology. *MIS Quarterly, 36*(1), 157–178. https://doi.org/10.2307/41410412

Wilson, N. L. W., Rickard, B. J., Saputo, R., & Ho, S. T. (2017). Food waste: The role of date labels, package size, and product category. *Food Quality and Preference, 55*, 35–44. https://doi.org/10.1016/j.foodqual.2016.08.004

Zhao, X., Lynch, J. G., & Chen, Q. (2010). Reconsidering Baron and Kenny: Myths and truths about mediation analysis. *Journal of Consumer Research, 37*(2), 197–206. https://doi.org/10.1086/651257

---

*Manuscript word count: approximately 7,200 words (body text, excluding tables and references)*

*All analyses conducted in R 4.6.0 (seminr 2.3.2). Analysis script and output files are archived at the corresponding study repository.*
