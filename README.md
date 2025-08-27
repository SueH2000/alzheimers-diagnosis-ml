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
  ```

---

### Quickstart

- Requirements: Python 3.11+ recommended
- Create and activate a virtual environment and install deps:
  ```bash
  make install
  ```
- Execute the notebook reproducibly with your dataset:
  ```bash
  make run CSV_PATH=path/to/your_data.csv
  ```
- Export the executed notebook to HTML:
  ```bash
  make export-html
  ```

### Alternative: run via script
You can run the notebook headlessly using a small runner script:
```bash
python scripts/run_notebook.py --csv path/to/your_data.csv \
  --in-nb Alzheimers-diagnosis-ml.ipynb \
  --out-nb outputs/run.ipynb
```

### Repository structure
- `Alzheimers-diagnosis-ml.ipynb`: main analysis notebook
- `scripts/run_notebook.py`: executes the notebook with a `CSV_PATH` parameter
- `outputs/`: generated executed notebooks/reports (created on demand)
- `Makefile`: convenient `install`, `run`, `export-html`, `format`, `clean` targets
- `requirements.txt`: runtime and notebook tooling dependencies
- `pyproject.toml`: config for Black, Ruff, and isort
- `.pre-commit-config.yaml`: local lint/format hooks
- `.github/workflows/ci.yml`: CI to lint and smoke-check export

### Development
- Install pre-commit hooks (optional but recommended):
  ```bash
  pip install pre-commit && pre-commit install
  ```
- Code style:
  - Ruff for linting: `ruff check .`
  - Black for formatting: `black .`
  - isort for imports: `isort .`

### Notes
- Dataset is CC BY 4.0 as cited above. Ensure you comply with the dataset’s license.
- The notebook expects a valid `CSV_PATH` and will perform EDA, feature selection, clustering, and classification as described above.

### Live report (GitHub Pages)
- On every push to `main`, CI builds and publishes `outputs/report.html` to GitHub Pages.
- Enable Pages in Settings → Pages → Build and deployment: Source “GitHub Actions”.
- The live report will be available at a stable URL like:
  `https://<your-username>.github.io/<your-repo>/report.html`.
- For pull requests, CI also attaches the HTML as an artifact for preview.
