# Downloads the Tesseract OCR engine into lib/ocr/ so OCR works offline. Run once: python get_ocr_engine.py
import os, urllib.request
V=C="5.1.1"; B="https://cdn.jsdelivr.net/npm"
os.makedirs("lib/ocr", exist_ok=True)
files={"tesseract.min.js":f"{B}/tesseract.js@{V}/dist/tesseract.min.js","worker.min.js":f"{B}/tesseract.js@{V}/dist/worker.min.js"}
for f in ["tesseract-core","tesseract-core-simd","tesseract-core-lstm","tesseract-core-simd-lstm"]: files[f+".wasm.js"]=f"{B}/tesseract.js-core@{C}/{f}.wasm.js"
for n,u in files.items():
    print("Downloading",n); urllib.request.urlretrieve(u,os.path.join("lib","ocr",n))
print("Done. Reload the editor: OCR now runs offline.")
