# eval/a3_cache/

Simulation logs used as Agent A input. Each file is named `<pair>.log` and contains
only the lines Agent A may see: `Hint: Output ...` and `Mismatches: ...`.

| Folder | Pairs | Source |
|---|---|---|
| `S/` | 737 | `data/injected/` |
| `X400/` | 47 | `data/stitched/X400/` (F1 dev) |
| `X400_tune/` | 386 | `data/stitched/X400_tune/` (dev tuning) |
| `X400_heldout/` | 238 | `data/stitched/X400_heldout/` |

Regenerate:

```bash
python eval/agent_a_v3_eval.py cache --tier S
python eval/agent_a_v3_eval.py cache --tier X400
python eval/agent_a_v3_eval.py cache --tier X400_tune
python eval/agent_a_v3_eval.py cache --tier X400_heldout
```

The cache is derived data. It is committed because it makes Agent A evaluation
reproducible without re-running Icarus. Do not add answer keys or reference code.
