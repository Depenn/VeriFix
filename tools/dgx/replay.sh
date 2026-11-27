#!/bin/bash
# Replay offline di DGX: cache jawaban dari laptop, tanpa panggilan model.
cd ~/vfx/VeriFix
export PATH=$HOME/vfx/local/bin:$PATH FIXER_BACKEND=http ZEN_BASE_URL=http://localhost:11435/v1 FIXER_MODEL=qwen3.8:latest FIXER_API_KEY=ollama FIXER_REASONING_EFFORT=none FIXER_SEED=42
PY=~/vfx/venv/bin/python
run() { # nama asal pairs tiers conds
  name=$1; src=results/v3/$2; out=results/dgx_replay/$1; mkdir -p $out
  for d in $src/*/; do c=$(basename $d); [ "$c" = work ] && continue; ls $d/fix_v3_*.json >/dev/null 2>&1 || continue; mkdir -p $out/$c; cp $d/fix_v3_*.json $out/$c/; done
  echo "== $name start $(date +%T)"
  $PY scripts/run_f1.py --offline --pairs-file $3 --out $out --tiers $4 --conditions $5 > results/dgx_replay/$name.log 2>&1
  echo "== $name exit=$? $(date +%T)"
}
run k3_dev k3_dev eval/k3_dev_pairs.txt X400 K3
run f4_ladder f4_ladder eval/f4_pairs.txt X400_tune K3,K3v2,K1
run f6_r f6_r eval/f6_r_pairs.txt R K1,K3 &
run f6_o f6_o eval/f6_o_pairs.txt OS,OX400 K1,K3 &
run f6_inti f6_inti eval/f6_inti_pairs.txt S,X150_heldout,X400_heldout K0,K1,K3,K4 &
wait
echo ALL_DONE
