#!/usr/bin/env python3
"""Extract text from the exact uploaded RBSE Rajasthan Ko Jano Part 2 PDF.

Text extraction is for internal question-bank research. The script verifies the
PDF bytes before reading and uses Hindi/English OCR only on pages with a weak
text layer. It writes review artifacts; it never writes to the live database.
"""
from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

from pypdf import PdfReader
from krutidev_unicode import to_unicode

EXPECTED_SHA256 = "4835aaa8f21359c9bd8bc3a4ae8da10cb9ef9704afc1a8cfd3c6796a3329eebb"
EXPECTED_SIZE = 6_463_460
CHAPTER_MARKER = re.compile(
    r"(?:अध्याय|अध्‍याय)\s*[-–—:]?\s*([0-9०-९]+)",
    re.MULTILINE,
)


def run_ocr(pdf: Path, page_number: int, output_dir: Path) -> str:
    stem = output_dir / f"ocr-page-{page_number:03d}"
    image_path = stem.with_suffix(".png")
    subprocess.run(
        [
            "pdftoppm", "-f", str(page_number), "-l", str(page_number),
            "-r", "240", "-png", "-singlefile", str(pdf), str(stem),
        ],
        check=True,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    completed = subprocess.run(
        ["tesseract", str(image_path), "stdout", "-l", "hin+eng", "--psm", "6"],
        check=True,
        text=True,
        capture_output=True,
    )
    image_path.unlink(missing_ok=True)
    return completed.stdout.strip()


def main() -> int:
    if len(sys.argv) != 3:
        raise SystemExit("usage: extract_rkj_part2_chapter3.py PDF OUTPUT_DIR")
    pdf = Path(sys.argv[1])
    out = Path(sys.argv[2])
    out.mkdir(parents=True, exist_ok=True)

    data = pdf.read_bytes()
    digest = hashlib.sha256(data).hexdigest()
    if len(data) != EXPECTED_SIZE or digest != EXPECTED_SHA256:
        raise SystemExit(
            f"source identity mismatch: size={len(data)} sha256={digest}"
        )

    reader = PdfReader(str(pdf))
    pages = []
    for index, page in enumerate(reader.pages, start=1):
        extracted = (page.extract_text() or "").strip()
        method = "text-layer"
        if len(re.sub(r"\s+", "", extracted)) < 40:
            ocr_text = run_ocr(pdf, index, out)
            if len(ocr_text) > len(extracted):
                extracted = ocr_text
                method = "hindi-ocr-fallback"
        unicode_text = to_unicode(extracted, keep_english=True)
        matches = [m.group(1) for m in CHAPTER_MARKER.finditer(unicode_text)]
        pages.append({
            "pdf_page": index,
            "extraction_method": method,
            "chapter_markers": matches,
            "raw_legacy_text": extracted,
            "text": unicode_text,
        })

    payload = {
        "source_file": pdf.name,
        "source_size_bytes": len(data),
        "source_sha256": digest,
        "pdf_page_count": len(reader.pages),
        "extraction_policy": "text layer; Hindi/English OCR fallback for weak pages",
        "pages": pages,
    }
    (out / "all_pages.json").write_text(
        json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    with (out / "all_pages.txt").open("w", encoding="utf-8") as handle:
        handle.write(
            f"SOURCE={pdf.name}\nSIZE={len(data)}\nSHA256={digest}\n"
            f"PDF_PAGES={len(reader.pages)}\n\n"
        )
        for item in pages:
            handle.write(
                f"===== PDF PAGE {item['pdf_page']} "
                f"[{item['extraction_method']}] "
                f"[chapter markers: {','.join(item['chapter_markers'])}] =====\n"
            )
            handle.write(item["text"] + "\n\n")

    index_lines = []
    for item in pages:
        if item["chapter_markers"]:
            preview = re.sub(r"\s+", " ", item["text"])[:1200]
            index_lines.append(
                f"PDF PAGE {item['pdf_page']} markers={item['chapter_markers']}\n{preview}\n"
            )
    (out / "chapter_marker_index.txt").write_text(
        "\n".join(index_lines) or "No chapter markers detected by regex.\n",
        encoding="utf-8",
    )
    print(
        f"Verified exact source: {len(data)} bytes; SHA-256 {digest}; "
        f"{len(reader.pages)} PDF pages."
    )
    print(
        f"Extracted {len(pages)} pages; OCR fallback used on "
        f"{sum(p['extraction_method'] == 'hindi-ocr-fallback' for p in pages)} pages."
    )
    print("Chapter marker index (Unicode Hindi after Kruti Dev decoding):")
    print((out / "chapter_marker_index.txt").read_text(encoding="utf-8"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
