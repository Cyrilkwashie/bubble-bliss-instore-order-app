import urllib.request
import os
import ssl

# Disable SSL verification for download
ctx = ssl.create_default_context()
ctx.check_hostname = False
ctx.verify_mode = ssl.CERT_NONE

downloads = [
    ("https://i.pinimg.com/1200x/75/90/5e/75905e7379a7d7f2a072c1769737d81a.jpg", "hq_special.png"),
    ("https://i.pinimg.com/1200x/bc/ff/c0/bcffc047d62ea4b955da5695799737a8.jpg", "milkshake.png"),
    ("https://i.pinimg.com/1200x/3b/e0/0f/3be00fc8341c7030354b8fa828cf5472.jpg", "shawarma.png"),
]

for url, filename in downloads:
    dest = os.path.join("assets", "images", "menu", filename)
    print(f"Downloading {filename}...")
    try:
        urllib.request.urlretrieve(url, dest)
        size = os.path.getsize(dest)
        print(f"  OK - {size} bytes")
    except Exception as e:
        print(f"  FAILED: {e}")
