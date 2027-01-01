---
name: stirling-pdf
description: Process PDFs (compress, OCR, convert, merge, split, rotate, watermark, password-protect, inspect) through a self-hosted Stirling PDF server's REST API.
license: MIT
---

# Stirling PDF

Use this skill for PDF work through a self-hosted Stirling PDF REST API. Files are uploaded to the configured server for processing; delete temporary inputs and outputs when finished.

## Configuration

Store the server configuration outside the repository under `${XDG_CONFIG_HOME:-$HOME/.config}/stirling-pdf/`:

- `url` — server base URL, for example `http://localhost:8080`
- `api-key` — API key (mode 600), required when login is enabled

```bash
cfg=${XDG_CONFIG_HOME:-$HOME/.config}/stirling-pdf
base=$(cat "$cfg/url" 2>/dev/null)
key=$(cat "$cfg/api-key" 2>/dev/null)
[ -n "$base" ] || { echo "Missing $cfg/url: write the Stirling PDF base URL there" >&2; exit 1; }
base=${base%/}
auth=()
[ -n "$key" ] && auth=(-H "X-API-KEY: $key")
```

Keep the key only in `api-key` (mode 600), out of the repository, scripts, and logs. With login disabled on the server, no `api-key` file is needed and the examples omit the header. A missing or invalid key returns `401`.

## Discover the API

- Health check (no key): `GET $base/api/v1/info/status`
- Swagger UI: `$base/swagger-ui/index.html`
- OpenAPI spec: `GET $base/v1/api-docs`

Operations are `POST /api/v1/<category>/<operation>` with `multipart/form-data`. File field names and required fields vary by endpoint; read the spec instead of guessing:

```bash
curl -sS "$base/v1/api-docs" | jq -r '.paths | keys[] | select(test("ocr|compress|convert/pdf"))'
curl -sS "$base/v1/api-docs" | jq '.paths["/api/v1/misc/ocr-pdf"].post.requestBody.content["multipart/form-data"].schema'
```

The spec's `$ref` names the request schema under `.components.schemas`. Send list parameters as repeated `-F name=value` fields. Responses are processed file bytes (or JSON for analysis endpoints): pass `-o file` and check the status with `-w '%{http_code}\n'`; non-2xx bodies are errors, not PDFs. Examples below were verified against Stirling PDF 3.5.0; use `/v1/api-docs` when a server version differs.

For long jobs, add `?async=true` to the operation URL to get a job ID instead of the file, poll `GET /api/v1/general/job/{jobId}`, then download the result from `GET /api/v1/general/job/{jobId}/result`.

## Recipes

All examples assume `$base` and `$auth` are set as above.

Compress a PDF:

```bash
curl -sS -X POST "$base/api/v1/misc/compress-pdf" "${auth[@]}" \
  -F "fileInput=@in.pdf" -F "optimizeLevel=5" \
  -F "linearize=false" -F "normalize=false" -F "grayscale=false" \
  -o compressed.pdf -w '%{http_code}\n'
```

OCR a scan in English and German:

```bash
curl -sS -X POST "$base/api/v1/misc/ocr-pdf" "${auth[@]}" \
  -F "fileInput=@scan.pdf" -F "languages=eng" -F "languages=deu" \
  -F "ocrType=skip-text" -F "ocrRenderType=hocr" \
  -o searchable.pdf -w '%{http_code}\n'
```

Convert PDF to Word (`outputFormat=docx` or `odt`):

```bash
curl -sS -X POST "$base/api/v1/convert/pdf/word" "${auth[@]}" \
  -F "fileInput=@document.pdf" -F "outputFormat=docx" \
  -o document.docx -w '%{http_code}\n'
```

Convert PDF to text (`outputFormat=txt` or `rtf`):

```bash
curl -sS -X POST "$base/api/v1/convert/pdf/text" "${auth[@]}" \
  -F "fileInput=@document.pdf" -F "outputFormat=txt" \
  -o document.txt -w '%{http_code}\n'
```

Merge PDFs (repeat `fileInput` in desired order):

```bash
curl -sS -X POST "$base/api/v1/general/merge-pdfs" "${auth[@]}" \
  -F "fileInput=@a.pdf" -F "fileInput=@b.pdf" \
  -F "sortType=orderProvided" -F "removeCertSign=true" \
  -o merged.pdf -w '%{http_code}\n'
```

Split at page 2 and page 5 (`pageNumbers` accepts `"all"`, comma lists, ranges like `"1,3,5-9"`); multiple outputs arrive as a ZIP:

```bash
curl -sS -X POST "$base/api/v1/general/split-pages" "${auth[@]}" \
  -F "fileInput=@in.pdf" -F "pageNumbers=2,5" \
  -o split.zip -w '%{http_code}\n'
```

Rotate all pages clockwise (`angle` is `0`, `90`, `180`, or `270`):

```bash
curl -sS -X POST "$base/api/v1/general/rotate-pdf" "${auth[@]}" \
  -F "fileInput=@in.pdf" -F "angle=90" \
  -o rotated.pdf -w '%{http_code}\n'
```

Password-protect a PDF (`ownerPassword` must differ from `password` for restrictions to hold):

```bash
curl -sS -X POST "$base/api/v1/security/add-password" "${auth[@]}" \
  -F "fileInput=@in.pdf" -F "password=open-secret" -F "ownerPassword=owner-secret" \
  -F "keyLength=256" -F "preventPrinting=true" \
  -o protected.pdf -w '%{http_code}\n'
```

Add a text watermark:

```bash
curl -sS -X POST "$base/api/v1/security/add-watermark" "${auth[@]}" \
  -F "fileInput=@in.pdf" -F "watermarkType=text" -F "watermarkText=CONFIDENTIAL" \
  -F "fontSize=48" -F "rotation=45" -F "opacity=0.25" \
  -o watermarked.pdf -w '%{http_code}\n'
```

Basic PDF info and page count (returns JSON):

```bash
curl -sS -X POST "$base/api/v1/analysis/basic-info" "${auth[@]}" \
  -F "fileInput=@in.pdf" | jq
```
