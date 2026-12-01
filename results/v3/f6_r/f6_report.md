| Tier | Condition | N | Pass | Correct | Correct 95% | False pass | PASS 1 | Touches bug | Replies | Input tokens (median) | Seconds (median) | K3: top-1 contains bug | K3: ladder step of PASS | LIMIT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| R | K1 | 16 | 8 | 8 | 0.28–0.72 | 0 | 5 | 7 | 56 | 3474 | 15.6 |  |  | 0 |
| R | K3 | 16 | 8 | 8 | 0.28–0.72 | 0 | 6 | 7 | 55 | 3514 | 15.4 | 14 | {1: 6, 3: 1, 4: 1} | 0 |

**Primary comparisons (correct)**

| Tier | Test | Correct | Difference (points) | Cluster-bootstrap 95% | Left only | Right only | McNemar p |
|---|---|---|---|---|---|---|---|
| R | K3 vs K1 | 8 vs 8 / 16 | 0.0 | 0.0 to 0.0 | 0 | 0 | 1.0 |

**Exploratory (correct)**

| Tier | Test | Correct | Difference (points) | Cluster-bootstrap 95% | Left only | Right only | McNemar p |
|---|---|---|---|---|---|---|---|

**Dilution curve (% correct)**

| Condition | R |
|---|---|
| K1 | 50.0 |
| K3 | 50.0 |
