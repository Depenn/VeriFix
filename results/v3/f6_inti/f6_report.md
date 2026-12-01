| Tier | Condition | N | Pass | Correct | Correct 95% | False pass | PASS 1 | Touches bug | Replies | Input tokens (median) | Seconds (median) | K3: top-1 contains bug | K3: ladder step of PASS | LIMIT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S | K0 | 40 | 25 | 25 | 0.47–0.76 | 0 | 12 | 0 | 125 | 2943 | 17.1 |  |  | 0 |
| S | K1 | 40 | 37 | 36 | 0.77–0.96 | 1 | 36 | 36 | 53 | 1354 | 4.1 |  |  | 0 |
| S | K3 | 40 | 37 | 36 | 0.77–0.96 | 1 | 22 | 37 | 91 | 1839 | 8.3 | 24 | {1: 23, 2: 4, 3: 10} | 0 |
| S | K4 | 40 | 39 | 39 | 0.87–1.00 | 0 | 35 | 39 | 52 | 1360 | 4.0 |  |  | 0 |
| X150_heldout | K1 | 40 | 28 | 28 | 0.55–0.82 | 0 | 24 | 28 | 95 | 7376 | 11.4 |  |  | 0 |
| X150_heldout | K3 | 40 | 30 | 30 | 0.60–0.86 | 0 | 20 | 30 | 102 | 10548 | 23.4 | 24 | {1: 21, 2: 6, 3: 3} | 0 |
| X150_heldout | K4 | 40 | 37 | 36 | 0.77–0.96 | 1 | 35 | 37 | 56 | 6735 | 10.6 |  |  | 0 |
| X400_heldout | K1 | 40 | 27 | 27 | 0.52–0.80 | 0 | 23 | 27 | 96 | 18574 | 25.4 |  |  | 0 |
| X400_heldout | K3 | 40 | 28 | 28 | 0.55–0.82 | 0 | 21 | 28 | 103 | 18844 | 32.8 | 24 | {1: 22, 2: 4, 3: 2} | 0 |
| X400_heldout | K4 | 40 | 33 | 32 | 0.65–0.90 | 1 | 32 | 33 | 69 | 17714 | 23.6 |  |  | 0 |

**Primary comparisons (correct)**

| Tier | Test | Correct | Difference (points) | Cluster-bootstrap 95% | Left only | Right only | McNemar p |
|---|---|---|---|---|---|---|---|
| S | K3 vs K1 | 36 vs 36 / 40 | 0.0 | -9.8 to 10.0 | 2 | 2 | 1.0 |
| X150_heldout | K3 vs K1 | 30 vs 28 / 40 | 5.0 | -5.0 to 14.6 | 3 | 1 | 0.625 |
| X400_heldout | K3 vs K1 | 28 vs 27 / 40 | 2.5 | -7.9 to 13.2 | 3 | 2 | 1.0 |
| S | K4 vs K1 | 39 vs 36 / 40 | 7.5 | 0.0 to 16.3 | 3 | 0 | 0.25 |
| X150_heldout | K4 vs K1 | 36 vs 28 / 40 | 20.0 | 5.0 to 35.9 | 9 | 1 | 0.0215 |
| X400_heldout | K4 vs K1 | 32 vs 27 / 40 | 12.5 | 2.7 to 23.1 | 7 | 2 | 0.1797 |

**Exploratory (correct)**

| Tier | Test | Correct | Difference (points) | Cluster-bootstrap 95% | Left only | Right only | McNemar p |
|---|---|---|---|---|---|---|---|
| S | K3 vs K4 | 36 vs 39 / 40 | -7.5 | -15.9 to 0.0 | 0 | 3 | 0.25 |
| X150_heldout | K3 vs K4 | 30 vs 36 / 40 | -15.0 | -30.8 to -2.3 | 1 | 7 | 0.0703 |
| X400_heldout | K3 vs K4 | 28 vs 32 / 40 | -10.0 | -22.7 to 0.0 | 1 | 5 | 0.2188 |
| S | K0 vs K1 | 25 vs 36 / 40 | -27.5 | -52.6 to -2.4 | 4 | 15 | 0.0192 |

**Dilution curve (% correct)**

| Condition | S | X150_heldout | X400_heldout |
|---|---|---|---|
| K0 | 62.5 | — | — |
| K1 | 90.0 | 70.0 | 67.5 |
| K3 | 90.0 | 75.0 | 70.0 |
| K4 | 97.5 | 90.0 | 80.0 |
