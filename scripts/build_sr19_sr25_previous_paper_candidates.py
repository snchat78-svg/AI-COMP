#!/usr/bin/env python3
"""Restore and execute the audited SR-19..SR-25 Hindi builder implementation with verified payload segments."""
import base64
import gzip
import hashlib
import runpy
from pathlib import Path

root = Path(__file__).resolve().parents[1]
payload_dir = root / "scripts" / "sr19_sr25_payload"
encoded = "".join((payload_dir / f"part{i}.b64").read_text(encoding="ascii").strip() for i in range(8))
compressed = base64.b64decode(encoded, validate=True)
expected_sha256 = "3ad6c17b17875b5e36926b4167a3ce5d4fd9428dcbc7faa6206edeab7c978b6b"
actual_sha256 = hashlib.sha256(compressed).hexdigest()
if actual_sha256 != expected_sha256:
    raise SystemExit(f"Builder payload integrity failure: {actual_sha256}")
implementation = Path(__file__).with_name("build_sr19_sr25_previous_paper_candidates_impl.py")
implementation.write_bytes(gzip.decompress(compressed))
source = implementation.read_text(encoding="utf-8")
marker = "    last=None\n    for attempt in range(5):"
fallback = (
    "    if re.fullmatch(r'\\d+(?:[.,]\\d+)?(?:%|‰)?', text): return text\n"
    "    if re.fullmatch(r'[A-Da-d]', text): return text.upper()\n"
    "    if re.fullmatch(r'[A-Z]{1,5}', text): return text\n"
    "    if re.fullmatch(r'[A-D0-9,\\s./+\\-]+', text): return text\n"
    "    if re.fullmatch(r'\\d+[A-Za-z]{1,3}|[A-Za-z]{1,3}\\d+[A-Za-z0-9]*', text): return text\n"
    + marker
)
if marker not in source:
    raise SystemExit("Hindi translation fallback insertion point not found")
source = source.replace(marker, fallback, 1)
implementation.write_text(source, encoding="utf-8")
runpy.run_path(str(implementation), run_name="__main__")
