PYTHON := python3
PIP := $(PYTHON) -m pip
VENVDIR := .venv
ACTIVATE := . $(VENVDIR)/bin/activate

.PHONY: help
help:
	@echo "Available targets:"
	@echo "  make venv        - Create virtual environment"
	@echo "  make install     - Install dependencies into venv"
	@echo "  make run         - Run notebook with papermill (CSV_PATH must be set)"
	@echo "  make export-html - Export executed notebook to HTML"
	@echo "  make format      - Run ruff, isort, black"
	@echo "  make clean       - Remove caches and build artifacts"

$(VENVDIR)/bin/activate:
	$(PYTHON) -m venv $(VENVDIR)

venv: $(VENVDIR)/bin/activate

install: venv
	$(ACTIVATE) && $(PIP) install --upgrade pip
	$(ACTIVATE) && $(PIP) install -r requirements.txt

# Papermill execution; override CSV_PATH on CLI
# Example: make run CSV_PATH=data/alzheimers.csv
run:
	@if [ -z "$(CSV_PATH)" ]; then echo "CSV_PATH is required (e.g., make run CSV_PATH=data/data.csv)"; exit 1; fi
	$(ACTIVATE) && mkdir -p outputs
	$(ACTIVATE) && papermill Alzheimers-diagnosis-ml.ipynb outputs/run.ipynb -p CSV_PATH "$(CSV_PATH)"

export-html:
	$(ACTIVATE) && jupyter nbconvert --to html outputs/run.ipynb --output outputs/report.html

format:
	$(ACTIVATE) && ruff check --fix .
	$(ACTIVATE) && isort .
	$(ACTIVATE) && black .

clean:
	rm -rf __pycache__ .pytest_cache .ruff_cache .mypy_cache .ipynb_checkpoints build dist *.egg-info outputs/*.ipynb outputs/*.html