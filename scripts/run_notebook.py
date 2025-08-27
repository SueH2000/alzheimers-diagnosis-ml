#!/usr/bin/env python3
import argparse
import pathlib
import sys

try:
	import papermill as pm
except Exception:
	print("papermill is required. Install with: pip install papermill", file=sys.stderr)
	raise


def main() -> None:
	parser = argparse.ArgumentParser(description="Execute notebook with a CSV_PATH parameter")
	parser.add_argument("--csv", dest="csv_path", required=True, help="Path to input CSV")
	parser.add_argument(
		"--in-nb",
		dest="input_nb",
		default="Alzheimers-diagnosis-ml.ipynb",
		help="Input notebook path",
	)
	parser.add_argument(
		"--out-nb",
		dest="output_nb",
		default="outputs/run.ipynb",
		help="Output executed notebook path",
	)
	args = parser.parse_args()

	output_path = pathlib.Path(args.output_nb)
	output_path.parent.mkdir(parents=True, exist_ok=True)

	pm.execute_notebook(
		args.input_nb,
		args.output_nb,
		parameters={"CSV_PATH": args.csv_path},
	)


if __name__ == "__main__":
	main()