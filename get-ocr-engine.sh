#!/bin/sh
# Downloads the Tesseract OCR engine (JavaScript + WebAssembly) into lib/ocr/ so OCR works fully offline.
# Run automatically by Render on every deploy (see render.yaml), or by hand: sh get-ocr-engine.sh
set -e
V=5.1.1; C=5.1.1; B=https://cdn.jsdelivr.net/npm
mkdir -p lib/ocr
curl -fL "$B/tesseract.js@$V/dist/tesseract.min.js" -o lib/ocr/tesseract.min.js
curl -fL "$B/tesseract.js@$V/dist/worker.min.js"    -o lib/ocr/worker.min.js
for f in tesseract-core tesseract-core-simd tesseract-core-lstm tesseract-core-simd-lstm; do
  curl -fL "$B/tesseract.js-core@$C/$f.wasm.js" -o "lib/ocr/$f.wasm.js"
done
echo "Done. Reload the editor: OCR now runs offline."
