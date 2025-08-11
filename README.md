# Alzheimer’s Disease Diagnosis – EDA, Clustering, and Classification

Early, clean, and reproducible pipeline for predicting Alzheimer’s disease (AD) diagnosis using clinical & lifestyle features.

**Highlights**
- EDA: violin plots (numerical), categorical distributions, correlation heatmap  
- Correlation-based feature selection (top N)
- K-Means clustering (elbow + silhouette) for pattern discovery
- Supervised models: Decision Tree & Random Forest with accuracy/precision/recall/F1


**Data**
 @misc{rabie_el_kharoua_2024,
	title={🧠 Alzheimer's Disease Dataset 🧠},
	url={https://www.kaggle.com/dsv/8668279},
	DOI={10.34740/KAGGLE/DSV/8668279},
	publisher={Kaggle},
	author={Rabie El Kharoua},
	year={2024}}

  (CC BY 4.0)
- Place your CSV locally.
- In the notebook, set:
  ```python
  CSV_PATH = "path/to/your_data.csv"
---
