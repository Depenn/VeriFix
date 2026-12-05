| Tier | Condition | Pass TB | Correct, official | Correct, re-judge | Proven equivalent | Different | Unknown: 24-step bound | Unknown: Yosys aborted |
|---|---|---|---|---|---|---|---|---|
| S | K0 | 25 | 25 | 25 | 19 | 0 | 4 | 2 |
| S | K1 | 37 | 36 | 36 | 25 | 1 | 10 | 1 |
| S | K3 | 37 | 36 | 37 | 26 | 0 | 9 | 2 |
| S | K4 | 39 | 39 | 39 | 27 | 0 | 10 | 2 |
| X150 | K1 | 28 | 28 | 28 | 3 | 0 | 19 | 6 |
| X150 | K3 | 30 | 30 | 30 | 3 | 0 | 20 | 7 |
| X150 | K4 | 37 | 36 | 37 | 3 | 0 | 26 | 8 |
| X400 | K1 | 27 | 27 | 27 | 0 | 0 | 6 | 21 |
| X400 | K3 | 28 | 28 | 28 | 0 | 0 | 8 | 20 |
| X400 | K4 | 33 | 32 | 33 | 0 | 0 | 9 | 24 |
| OS | K1 | 20 | 20 | 20 | 18 | 0 | 2 | 0 |
| OS | K3 | 19 | 19 | 19 | 16 | 0 | 3 | 0 |
| OX400 | K1 | 12 | 12 | 12 | 0 | 0 | 1 | 11 |
| OX400 | K3 | 14 | 13 | 13 | 0 | 1 | 2 | 11 |
| R | K1 | 8 | 8 | 8 | 7 | 0 | 1 | 0 |
| R | K3 | 8 | 8 | 8 | 7 | 0 | 1 | 0 |

Re-judge: same judge, Yosys wall-clock limit removed, 24-step bound kept, 16 GB memory cap per process. "Yosys aborted" = no verdict printed (out of memory in the sampled case).
