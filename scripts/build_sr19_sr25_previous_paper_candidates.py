#!/usr/bin/env python3
"""Restore and execute the audited SR-19..SR-25 builder implementation."""
import base64
import gzip
import hashlib
import runpy
from pathlib import Path

root = Path(__file__).resolve().parents[1]
payload_dir = root / "scripts" / "sr19_sr25_payload"
encoded = "".join((payload_dir / f"part{i}.b64").read_text(encoding="ascii").strip() for i in range(8))
compressed = base64.b64decode(encoded, validate=True)
expected_sha256 = "81ffe0b5e9fd9a3d796f6c1266dd76432d56f4db39e0ce7a1fa900dfcb01b856"
actual_sha256 = hashlib.sha256(compressed).hexdigest()
if actual_sha256 != expected_sha256:
    raise SystemExit(f"Builder payload integrity failure: {actual_sha256}")
implementation = Path(__file__).with_name("build_sr19_sr25_previous_paper_candidates_impl.py")
implementation.write_bytes(gzip.decompress(compressed))
runpy.run_path(str(implementation), run_name="__main__")
