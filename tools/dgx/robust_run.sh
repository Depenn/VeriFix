#!/bin/bash
# Uji ketahanan F6 di DGX: 3 worker, 16 GB per proses, prioritas rendah. O dulu, lalu Inti.
cd ~/vfx/VeriFix; export PATH=$HOME/vfx/local/bin:$PATH
ulimit -v 16000000
for pkg in f6_o f6_inti; do
  nice -n 19 ~/vfx/venv/bin/python scripts/f6_robust_judge.py --out results/v3/$pkg --workers 3 >> ~/vfx/robust_$pkg.log 2>&1
  echo "$pkg exit=$?" >> ~/vfx/robust_status.log
done
echo ALL_DONE >> ~/vfx/robust_status.log
