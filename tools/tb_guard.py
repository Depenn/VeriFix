import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TB_DIR = ROOT / "Dataset" / "patched"
HASH_FILE = ROOT / "results" / "tb_hashes.json"


def _hash_file(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


# Yang dikunci: testbench DAN modul referensi. Agent C membandingkan keluaran
# kandidat dengan RefModule, jadi mengubah `_ref.sv` sama curangnya dengan
# mengubah testbench (ditambahkan 5 Nov 2026; sebelumnya hanya `_test.sv`).
PATTERNS = ("*_test.sv", "*_ref.sv")


def _collect() -> dict:
    out = {}
    for pat in PATTERNS:
        for p in sorted(TB_DIR.glob(pat)):
            out[p.name] = _hash_file(p)
    return dict(sorted(out.items()))


def snapshot() -> dict:
    data = _collect()
    HASH_FILE.parent.mkdir(parents=True, exist_ok=True)
    HASH_FILE.write_text(json.dumps(data, indent=2), encoding="utf-8")
    return data


def verify() -> list:
    if not HASH_FILE.exists():
        raise RuntimeError("no snapshot; run `python tools/tb_guard.py snapshot` first")
    saved = json.loads(HASH_FILE.read_text(encoding="utf-8"))
    now = _collect()
    changed = []
    for name, h in saved.items():
        if name not in now:
            changed.append(f"{name} (deleted)")
        elif now[name] != h:
            changed.append(f"{name} (modified)")
    for name in now:
        if name not in saved:
            changed.append(f"{name} (new)")
    return changed


def main():
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd == "snapshot":
        data = snapshot()
        n_tb = sum(k.endswith("_test.sv") for k in data)
        print(f"snapshot ok: {len(data)} berkas ({n_tb} testbench + {len(data) - n_tb} referensi) -> {HASH_FILE}")
    elif cmd == "verify":
        changed = verify()
        if changed:
            print("TAMPERED:")
            for c in changed:
                print(" ", c)
            sys.exit(1)
        print("all testbench hashes match")
    else:
        print("usage: python tools/tb_guard.py snapshot|verify")
        sys.exit(2)


if __name__ == "__main__":
    main()
