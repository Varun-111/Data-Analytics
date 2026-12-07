from pathlib import Path

import kagglehub

# Keep dataset files in this project, regardless of where the script is run.
dataset_dir = Path(__file__).resolve().parent / "data" / "superstore"
path = kagglehub.dataset_download(
    "vivek468/superstore-dataset-final",
    output_dir=str(dataset_dir),
)

print("Path to dataset files:", path)
