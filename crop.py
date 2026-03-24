import sys
import subprocess

# Ensure Pillow is installed
try:
    from PIL import Image
except ImportError:
    subprocess.check_call([sys.executable, "-m", "pip", "install", "pillow"])
    from PIL import Image

def crop_image(path, out_path):
    img = Image.open(path)
    width, height = img.size
    
    # Crop the top 15% (to remove the 'Crop' button) and bottom 10%
    top = int(height * 0.15)
    bottom = int(height * 0.90)
    left = 0
    right = width
    
    cropped = img.crop((left, top, right, bottom))
    cropped.save(out_path)
    print(f"Successfully cropped. Original: {height}px, New: {bottom - top}px")

if __name__ == "__main__":
    crop_image("C:/Users/iadit/Downloads/Portfolio/assets/profile.png", "C:/Users/iadit/Downloads/Portfolio/assets/profile.png")
