from PIL import Image, ImageSequence
from pathlib import Path

# Define input and output root directories
gif_dir = Path("gifs")
out_root = Path("images")
out_root.mkdir(exist_ok=True)

# Iterate over all GIFs in the gifs directory
for gif_path in gif_dir.glob("*.gif"):
    # Derive lowercase stem for naming (e.g., blink)
    stem = gif_path.stem.lower()
    
    # Define output directory for this GIF
    outdir = out_root / f"{stem}_frames"
    outdir.mkdir(exist_ok=True)
    
    print(f"Processing {gif_path} -> {outdir}")
    
    # Open the GIF and extract frames
    im = Image.open(gif_path)
    for i, frame in enumerate(ImageSequence.Iterator(im)):
        frame = frame.convert("RGBA")  # keep transparency if present
        frame_path = outdir / f"frame_{stem}_{i:03d}.png"
        frame.save(frame_path)

print("✅ All GIFs processed successfully.")