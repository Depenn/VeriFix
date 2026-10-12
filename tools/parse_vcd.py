import re
from pathlib import Path
from typing import Dict, List, Tuple, Optional


class VCDParser:
    def __init__(self):
        self.timescale = ""
        self.vars: Dict[str, str] = {}
        self.changes: List[Tuple[int, str, str]] = []
        self.max_time = 0

    def parse(self, vcd_path: Path) -> "VCDParser":
        text = vcd_path.read_text(errors="ignore")
        current_time = 0
        for line in text.splitlines():
            s = line.rstrip()
            if not s:
                continue
            if s.startswith("$enddefinitions"):
                continue
            if s.startswith("$var"):
                m = re.match(r'^\$var\s+\S+\s+(\d+)\s+(\S+)\s+(.+?)\s*\$end$', s)
                if not m:
                    m2 = re.match(r'^\$var\s+.*?\s+(\S+)\s+([^$]+?)\s*\$end$', s)
                    if m2:
                        vid, vname = m2.groups()
                        vname = vname.strip().strip('"')
                        self.vars[vid] = vname
                        continue
                else:
                    size, vid, vname = m.groups()
                    vname = vname.strip().strip('"')
                    self.vars[vid] = vname
                continue
            if s.startswith("$scope") or s.startswith("$upscope"):
                continue
            if s.startswith("$dumpvars"):
                continue
            if s.startswith("#"):
                try:
                    current_time = int(s[1:])
                    if current_time > self.max_time:
                        self.max_time = current_time
                except ValueError:
                    pass
                continue
            m1 = re.match(r'^([01xzXZbB])([^\s]+)$', s.strip())
            if m1:
                val, vid = m1.groups()
                self.changes.append((current_time, vid, val))
                continue
            m2 = re.match(r'^([bB])([01xzXZ]+)\s+(\S+)$', s.strip())
            if m2:
                tval, bits, vid = m2.groups()
                self.changes.append((current_time, vid, bits))
                continue
        return self

    def find_first_mismatch_time(self, mismatch_ids: Optional[List[str]] = None) -> Optional[int]:
        candidates = mismatch_ids or []
        if not candidates:
            for vid, name in self.vars.items():
                if "mismatch" in name:
                    candidates.append(vid)
        seen0 = set()
        for t, vid, val in self.changes:
            if vid in candidates:
                v = str(val).lower()
                if v == "0":
                    seen0.add(vid)
                if v == "1" and vid in seen0:
                    return t
        return None

    def get_last_values_at(self, up_to_time: Optional[int] = None) -> Dict[str, str]:
        res: Dict[str, str] = {}
        limit = up_to_time if up_to_time is not None else 10**12
        for t, vid, val in self.changes:
            if t <= limit:
                res[vid] = str(val)
        return res

    def var_name(self, vid: str) -> str:
        return self.vars.get(vid, vid)
