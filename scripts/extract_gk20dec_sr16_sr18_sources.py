# Source-extraction helper for the three source PDFs; no candidate promotion occurs here.\nfrom __future__ import annotations

import csv
import hashlib
import json
import re
import subprocess
from pathlib import Path

from pypdf import PdfReader


SOURCES = [
    ("SR-16", Path("docs/sources/16. rpsc gk 20 Dec 26.pdf")),
    ("SR-17", Path("docs/sources/17. RPSC gk 20 Dec26.pdf")),
    ("SR-18", Path("docs/sources/18. rpsc gk gs 20 Dec 26 .pdf")),
]


def render_pages(source: Path, image_dir: Path) -> list[Path]:
    image_dir.mkdir(parents=True, exist_ok=True)
    prefix = image_dir / "page"
    subprocess.run(
        [
            "pdftoppm", "-r", "150", "-jpeg", "-jpegopt", "quality=82",
            str(source), str(prefix),
        ],
        check=True,
    )
    return sorted(
        image_dir.glob("page-*.jpg"),
        key=lambda path: int(path.stem.rsplit("-", 1)[1]),
    )


def main() -> None:
    out = Path("paper-extraction")
    out.mkdir(parents=True, exist_ok=True)
    manifest = {
        "series": "GK 20 Dec 2026 — SR 16–18",
        "quality_boundary": (
            "Embedded text/Tesseract OCR is a transcription aid, not proof. "
            "Every numbered question, stem, option, answer and explanation "
            "must be checked against rendered original pages and the applicable "
            "official answer key before publication."
        ),
        "available_sources": [],
    }
    index_rows: list[dict[str, object]] = []

    for source_id, source in SOURCES:
        if not source.is_file():
            raise SystemExit(f"{source_id}: expected source PDF missing: {source}")
        payload = source.read_bytes()
        reader = PdfReader(str(source), strict=False)
        if reader.is_encrypted or not reader.pages:
            raise SystemExit(f"{source_id}: encrypted or empty PDF.")

        source_out = out / source_id.lower()
        images = render_pages(source, source_out / "page-images")
        if len(images) != len(reader.pages):
            raise SystemExit(
                f"{source_id}: rendered {len(images)} images for "
                f"{len(reader.pages)} pages."
            )

        page_records: list[dict[str, object]] = []
        chunks: list[str] = []
        embedded_pages = 0
        ocr_pages = 0
        for page_no, page in enumerate(reader.pages, start=1):
            embedded = (page.extract_text() or "").strip()
            devanagari = len(re.findall(r"[\u0900-\u097F]", embedded))
            selected = embedded
            method = "embedded-text"
            ocr_text = ""
            if len(embedded) < 160 or devanagari < 35:
                image = images[page_no - 1]
                result = subprocess.run(
                    [
                        "tesseract", str(image), "stdout", "-l", "hin+eng",
                        "--psm", "3",
                    ],
                    check=True,
                    capture_output=True,
                    text=True,
                )
                ocr_text = result.stdout.strip()
                if len(ocr_text) > len(selected):
                    selected = ocr_text
                    method = "tesseract-hin+eng"
            if method == "embedded-text":
                embedded_pages += 1
            else:
                ocr_pages += 1

            image_rel = images[page_no - 1].relative_to(out).as_posix()
            page_records.append({
                "pdf_page": page_no,
                "method": method,
                "text_layer_characters": len(embedded),
                "text_layer_devanagari_characters": devanagari,
                "ocr_characters": len(ocr_text),
                "selected_characters": len(selected),
                "rendered_image": image_rel,
                "needs_visual_review": True,
            })
            chunks.append(
                f"\n\n===== {source_id} | PDF PAGE {page_no} | "
                f"{method} | {len(selected)} chars =====\n{selected}"
            )
            index_rows.append({
                "source_id": source_id,
                "source_file": source.name,
                "pdf_page": page_no,
                "method": method,
                "text_layer_characters": len(embedded),
                "text_layer_devanagari_characters": devanagari,
                "ocr_characters": len(ocr_text),
                "selected_characters": len(selected),
                "rendered_image": image_rel,
                "needs_visual_review": True,
            })

        (source_out / "all_pages.txt").write_text("".join(chunks), encoding="utf-8")
        manifest["available_sources"].append({
            "source_id": source_id,
            "path": source.as_posix(),
            "file_name": source.name,
            "status": "EXTRACTED",
            "size_bytes": len(payload),
            "sha256": hashlib.sha256(payload).hexdigest(),
            "pdf_pages": len(reader.pages),
            "rendered_images": len(images),
            "embedded_text_pages": embedded_pages,
            "ocr_pages": ocr_pages,
            "total_selected_text_characters": sum(
                int(item["selected_characters"]) for item in page_records
            ),
            "pages": page_records,
        })
        print(
            f"{source_id}: pages={len(reader.pages)}, rendered={len(images)}, "
            f"embedded={embedded_pages}, OCR={ocr_pages}, "
            f"sha256={hashlib.sha256(payload).hexdigest()}"
        )

    if len(manifest["available_sources"]) != 3:
        raise SystemExit("Incomplete SR-16 to SR-18 source inventory.")
    (out / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    with (out / "page-index.csv").open(
        "w", newline="", encoding="utf-8-sig"
    ) as handle:
        writer = csv.DictWriter(handle, fieldnames=list(index_rows[0].keys()))
        writer.writeheader()
        writer.writerows(index_rows)
    print("SR-16 to SR-18: page-wise text and rendered images complete; visual QA remains mandatory.")


if __name__ == "__main__":
    main()
