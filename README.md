# SK Fintech: Credit Risk Assessment & Default Prediction Engine

An interactive, production-ready web application designed to evaluate loan applicants and predict default probabilities using an end-to-end Machine Learning pipeline.

---

## 🚀 Live Application
The product framework is deployed and accessible via cloud terminal:
👉 **[Click Here for the Live Demo Link](https://sanjaysahu121.shinyapps.io/fintech/)**

---

## 📌 1. Problem Statement
* **The Core Issue:** Financial institutions face high risks and significant monetary losses from Non-Performing Assets (NPAs) caused by borrower defaults.
* **The Data Challenge:** Real-world credit risk datasets are heavily imbalanced, containing a massive number of healthy accounts (Class 0) and a very small fraction of actual defaults (Class 1).
* **The Impact:** Standard models trained directly on this imbalanced data become biased toward the majority class, systematically failing to accurately identify high-risk default profiles.

---

## 💡 2. Proposed Solution
* **Balanced Machine Learning Pipeline:** Implemented an automated preprocessing framework that balances data density using down-sampling to prevent majority class bias.
* **Random Forest Classifier:** Deployed a robust, non-parametric ensemble model to catch complex, non-linear relationships between variables (Age, Income, Experience) without requiring assumptions like Z-statistics.
* **Dual-Layer Evaluation Engine:** Created a hybrid risk gatekeeper combining real-time machine learning predictions with strict operational corporate filters (Income $\ge \$30,000$, Experience $\ge 3$ years, Age $\ge 18$ years) to ensure instant risk mitigation.
* **Interactive Fintech Dashboard:** Deployed a client-facing R Shiny interface for quick, responsive, and color-coded risk assessment reports.

---

## 🛠️ 3. Tech Stack
* **Language:** R Programming (v4.5+)
* **Framework:** R Shiny & `bslib` (Custom Premium UI Theme)
* **Algorithms & Core Libraries:** `randomForest` & `caret`
* **Data Visualization & Wrangling:** `ggplot2` & base R data primitives (`na.omit`)

---

## ⚙️ 4. Prerequisites
Before running the application locally, install the required system libraries inside your R console:
```R
install.packages(c("shiny", "bslib", "randomForest", "caret"))
```

---

## 👤 Author & Developer
Sanjay Kumar 

 Data Scientist | MCA (Hons.) Data Science
