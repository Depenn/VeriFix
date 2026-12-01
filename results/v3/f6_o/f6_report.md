| Tier | Condition | N | Pass | Correct | Correct 95% | False pass | PASS 1 | Touches bug | Replies | Input tokens (median) | Seconds (median) | K3: top-1 contains bug | K3: ladder step of PASS | LIMIT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| OS | K1 | 30 | 20 | 20 | 0.49–0.81 | 0 | 16 | 20 | 77 | 1498 | 7.9 |  |  | 0 |
| OS | K3 | 30 | 19 | 19 | 0.46–0.78 | 0 | 5 | 19 | 114 | 4338 | 13.3 | 12 | {1: 7, 2: 1, 3: 8, 4: 3} | 0 |
| OX400 | K1 | 30 | 12 | 12 | 0.25–0.58 | 0 | 11 | 12 | 103 | 82668 | 43.0 |  |  | 0 |
| OX400 | K3 | 30 | 14 | 13 | 0.27–0.61 | 1 | 8 | 13 | 111 | 81426 | 82.6 | 12 | {1: 8, 2: 2, 3: 3, 4: 1} | 0 |

**Primary comparisons (correct)**

| Tier | Test | Correct | Difference (points) | Cluster-bootstrap 95% | Left only | Right only | McNemar p |
|---|---|---|---|---|---|---|---|
| OS | K3 vs K1 | 19 vs 20 / 30 | -3.3 | -20.6 to 13.8 | 2 | 3 | 1.0 |
| OX400 | K3 vs K1 | 13 vs 12 / 30 | 3.3 | -10.7 to 18.5 | 3 | 2 | 1.0 |

**Exploratory (correct)**

| Tier | Test | Correct | Difference (points) | Cluster-bootstrap 95% | Left only | Right only | McNemar p |
|---|---|---|---|---|---|---|---|

**Dilution curve (% correct)**

| Condition | OS | OX400 |
|---|---|---|
| K1 | 66.7 | 40.0 |
| K3 | 63.3 | 43.3 |
