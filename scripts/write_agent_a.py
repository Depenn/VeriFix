out = r"D:/My/_Academic/College/VERIFIX/VeriFix/src/agent_a_localizer.py"
code = """import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Optional, List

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
                for j in range(i, min(len(lines), i + 5)):
                    ll = lines[j - 1]
                    if "<=" not in ll and "=" in ll and "==" not in ll and "!=" not in ll and ">=" not in ll and "assign" not in ll:
                        res.append(Suspect(line=j, reason="blocking '=' in sequential always", confidence=0.95, rule="A1", evidence=ll.strip()[:60]))
                        break
        # A2
        for i, l in enumerate(lines, 1):
            if "always" in l and "@(*)" in l:
                for j in range(i, min(len(lines), i + 5)):
                    ll = lines[j - 1]
                    if "<=" in ll:
                        res.append(Suspect(line=j, reason="nonblocking '<=' in combinational always @(*)", confidence=0.95, rule="A2", evidence=ll.strip()[:60]))
                        break
        # A4
        for i, l in enumerate(lines, 1):
            if "if" in l and "&" in l and "&&" not in l:
                res.append(Suspect(line=i, reason="if uses bitwise '&'", confidence=0.8, rule="A4", evidence=l.strip()[:60]))
        # A3 simple: width-like hints
        for i, l in enumerate(lines, 1):
            if "assign" in l and "3'h" in l:
                res.append(Suspect(line=i, reason="possible width/truncation pattern", confidence=0.6, rule="A3", evidence=l.strip()[:60]))
        # A5: case default/duplicate? light
        for i, l in enumerate(lines, 1):
            if "case" in l:
                res.append(Suspect(line=i, reason="case statement (inspect values)", confidence=0.4, rule="A5", evidence=l.strip()[:40]))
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
        print(f"L{x.line}:{x.rule} {x.confidence:.2f}")

if __name__ == "__main__":
    main()
"""
with open(out, "w", encoding="utf-8") as f:
    f.write(code)
print("ok")
