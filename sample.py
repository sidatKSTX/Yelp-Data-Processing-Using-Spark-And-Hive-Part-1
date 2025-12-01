import os
import json
import random

SOURCE_DIR = "/home/ubuntu/spark4"
DEST_DIR = "/home/ubuntu/spark4/sample_data"
SAMPLE_SIZE = 1000

def sample_ndjson_file(filepath, dest_dir, sample_size):
    filename = os.path.basename(filepath)
    sample_filename = f"sample_{filename}"
    sample_path = os.path.join(dest_dir, sample_filename)

    reservoir = []
    try:
        with open(filepath, 'r', encoding='utf-8') as f:
            for i, line in enumerate(f):
                try:
                    obj = json.loads(line)
                    if i < sample_size:
                        reservoir.append(obj)
                    else:
                        j = random.randint(0, i)
                        if j < sample_size:
                            reservoir[j] = obj
                except json.JSONDecodeError:
                    continue  # skip bad lines

        with open(sample_path, 'w', encoding='utf-8') as f_out:
            json.dump(reservoir, f_out, indent=2)

        print(f"Sample written to: {sample_path}")
    except Exception as e:
        print(f"Failed to process {filepath}: {e}")

def process_all_json_files(source_dir, dest_dir, sample_size):
    os.makedirs(dest_dir, exist_ok=True)
    for filename in os.listdir(source_dir):
        if filename.endswith(".json"):
            filepath = os.path.join(source_dir, filename)
            sample_ndjson_file(filepath, dest_dir, sample_size)

# Run it
if __name__ == "__main__":
    process_all_json_files(SOURCE_DIR, DEST_DIR, SAMPLE_SIZE)
