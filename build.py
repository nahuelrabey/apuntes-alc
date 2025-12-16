import subprocess
from pathlib import Path

# Define directories
SOURCE_DIR = Path("src")
OUTPUT_DIR = Path("output_pdfs")

# Create the output directory if it doesn't exist
# Equivalent to: mkdir -p "$OUTPUT_DIR"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

# Loop through all .typ files in the source directory
# Equivalent to: for file in "$SOURCE_DIR"/*.typ
for typ_file in SOURCE_DIR.glob("*.typ"):
    if typ_file.is_file():
        # Define the output path
        # pathlib automatically handles filename extraction and extension replacement
        output_path = OUTPUT_DIR / typ_file.with_suffix(".pdf").name
        
        # Run the typst compile command
        print(f"Compiling {typ_file} to {output_path}")
        
        # subprocess.run is safer than os.system as it avoids shell injection issues
        try:
            subprocess.run(["typst", "compile", str(typ_file), str(output_path)], check=True)
        except subprocess.CalledProcessError as e:
            print(f"Error compiling {typ_file}: {e}")

print("Compilation finished.")