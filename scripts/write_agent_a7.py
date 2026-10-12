out = r"D:/My/_Academic/College/VERIFIX/VeriFix/src/agent_a_localizer.py"
code = r'''import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Optional, List
import re

@dataclass
class Suspect:
    line: int
    signal: Optional[str] = None
    reason: str = ""
    confidence: float = 0.0
    rule: str = ""
    evidence: Optional[str] = None

class Localizer:
    def __init__(self, topk: int = 10):
        self.topk = topk

    def localize(self, buggy_path):
        p = Path(buggy_path)
        text = p.read_text(errors="ignore")
        lines = text.splitlines()
        res: List[Suspect] = []
        # A1
        for i, l in enumerate(lines, 1):
            if "always" in l and ("posedge" in l or "negedge" in l):
                if "posedge" in l or "negedge" in l:
                    res.append(Suspect(line=i, reason="sequential always edge/sensitivity", confidence=0.9, rule="A1e", evidence=l.strip()[:60]))
                for j in range(i, min(len(lines), i + 5)):
                    ll = lines[j - 1]
                    if "<=" not in ll and "=" in ll and "==" not in ll and "!=" not in ll and ">=" not in ll and "assign" not in ll:
                        res.append(Suspect(line=j, reason="blocking '=' in sequential always", confidence=0.95, rule="A1", evidence=ll.strip()[:60]))
                        break
        # A2
        for i, l in enumerate(lines, 1):
            if "always" in l and "@(*)" in l:
                res.append(Suspect(line=i, reason="combinational always @(*)", confidence=0.6, rule="A2s", evidence=l.strip()[:60]))
                for j in range(i, min(len(lines), i + 5)):
                    ll = lines[j - 1]
                    if "<=" in ll:
                        res.append(Suspect(line=j, reason="nonblocking '<=' in combinational always @(*)", confidence=0.95, rule="A2", evidence=ll.strip()[:60]))
                        break
        # SENS
        for i, l in enumerate(lines, 1):
            if "always" in l and "@(" in l and "*" not in l:
                res.append(Suspect(line=i, reason="sensitivity list modified", confidence=0.92, rule="SENS", evidence=l.strip()[:60]))
        # A4
        for i, l in enumerate(lines, 1):
            if "if" in l and "&" in l and "&&" not in l:
                res.append(Suspect(line=i, reason="if uses bitwise '&'", confidence=0.8, rule="A4", evidence=l.strip()[:60]))
        # assign
        for i, l in enumerate(lines, 1):
            if "assign" in l:
                res.append(Suspect(line=i, reason="assign expression", confidence=0.75, rule="ASSIGN", evidence=l.strip()[:60]))
        # if
        for i, l in enumerate(lines, 1):
            if "if" in l:
                res.append(Suspect(line=i, reason="if condition", confidence=0.65, rule="IF", evidence=l.strip()[:60]))
        # expr
        for i, l in enumerate(lines, 1):
            if re.search(r'[\+\-\*\/\&\|\^]', l) and "=" in l and "always" not in l and "if" not in l and "case" not in l and "assign" not in l:
                res.append(Suspect(line=i, reason="assignment with operator", confidence=0.55, rule="EXPR", evidence=l.strip()[:50]))
        # A5 - case lines
        in_case = False
        for i, l in enumerate(lines, 1):
            if "case" in l and "endcase" not in l:
                in_case = True
                res.append(Suspect(line=i, reason="case statement", confidence=0.45, rule="A5", evidence=l.strip()[:40]))
            if in_case and "endcase" in l:
                in_case = False
            if in_case:
                # case item
                if ':' in l and 'default' not in l:
                    res.append(Suspect(line=i, reason="case item value", confidence=0.88, rule="A5v", evidence=l.strip()[:40]))
        # also general
        for i, l in enumerate(lines, 1):
            if re.search(r'^\s*\d+\'.', l) and ':' in l and 'default' not in l:
                res.append(Suspect(line=i, reason="case item value", confidence=0.88, rule="A5v", evidence=l.strip()[:40]))
        # initial
        for i, l in enumerate(lines, 1):
            if "initial" in l:
                res.append(Suspect(line=i, reason="initial block", confidence=0.88, rule="INIT", evidence=l.strip()[:40]))
                for j in range(i, min(len(lines), i + 2)):
                    ll = lines[j - 1]
                    if "=" in ll and "initial" not in ll:
                        res.append(Suspect(line=j, reason="initial assignment value", confidence=0.9, rule="INITv", evidence=ll.strip()[:40]))
                        break
        best = {}
        for x in res:
            k = (x.line, x.rule)
            if k not in best or x.confidence > best[k].confidence:
                best[k] = x
        outl = list(best.values())
        outl.sort(key=lambda x: (-x.confidence, x.rule, x.line))
        return outl[: self.topk]

def main():
    import sys
    if len(sys.argv) < 3 or sys.argv[1] != "--file":
        return
    for x in Localizer().localize(sys.argv[2]):
        print(f"L{x.line}:{x.rule} {x.confidence:.2f} {x.reason}")

if __name__ == "__main__":
    main()
'''
with open(out, "w", encoding="utf-8") as f:
    f.write(code)
print("ok")
