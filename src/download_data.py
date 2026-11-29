"""Download the Statlog (German Credit Data) dataset from the UCI repository.

The raw file is saved unchanged in data/raw/ so that every later step
can be reproduced from the same starting point.
"""

from pathlib import Path

from ucimlrepo import fetch_ucirepo

# UCI identifier of the Statlog (German Credit Data) dataset
UCI_DATASET_ID = 144

# Output folder, resolved from the repository root
RAW_DIR = Path(__file__).resolve().parents[1] / "data" / "raw"


def main() -> None:
    RAW_DIR.mkdir(parents=True, exist_ok=True)

    # Fetch features, target and metadata from UCI
    dataset = fetch_ucirepo(id=UCI_DATASET_ID)
    features = dataset.data.features
    target = dataset.data.targets

    # Keep features and target together in one raw file
    raw = features.join(target)
    raw_path = RAW_DIR / "german_credit_raw.csv"
    raw.to_csv(raw_path, index=False)

    # Save the variable descriptions to build the data dictionary later
    variables_path = RAW_DIR / "german_credit_variables.csv"
    dataset.variables.to_csv(variables_path, index=False)

    print(f"Rows: {raw.shape[0]}, columns: {raw.shape[1]}")
    print(f"Raw data saved to: {raw_path}")
    print(f"Variable descriptions saved to: {variables_path}")


if __name__ == "__main__":
    main()
