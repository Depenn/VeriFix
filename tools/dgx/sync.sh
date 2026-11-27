#!/bin/bash
# Kirim proyek dari laptop (Git Bash) ke DGX: ~/vfx/VeriFix = salinan persis working copy laptop
# (tanpa .git/.env/work), lalu dijadikan repo git dengan riwayat yang sama (bundle).
# Syarat: kunci SSH sudah dimuat user ke agent (lihat Documentation/DGX/Pelaksanaan.md).
set -euo pipefail
export SSH_AUTH_SOCK=${SSH_AUTH_SOCK:-$HOME/.ssh/agt.sock}
H=${DGX_HOST:-s111310521@120.125.96.103}
cd "$(dirname "$0")/../.."
git rev-parse HEAD > .pkg_commit
( cd .. && tar czf "$HOME/vfx_pkg.tgz" --exclude=VeriFix/.git --exclude='VeriFix/.env' --exclude='VeriFix/.env.*' \
    --exclude=VeriFix/work --exclude='__pycache__' --exclude='_validator' --exclude='.cache_ggshield' --exclude='.pytest_cache' VeriFix )
rm -f .pkg_commit
git bundle create "$HOME/vfx.bundle" "$(git branch --show-current)" 2>/dev/null
scp -q -o BatchMode=yes "$HOME/vfx_pkg.tgz" "$HOME/vfx.bundle" "$H:vfx/"
B=$(git branch --show-current)
# Ekstrak DI ATAS salinan lama: berkas laptop menimpa, hasil yang dibuat di DGX (mis. results/dgx_*) tetap ada.
ssh -o BatchMode=yes "$H" "cd ~/vfx && tar xzf vfx_pkg.tgz && rm vfx_pkg.tgz && cd VeriFix   && { [ -d .git ] || { git init -q && git config core.autocrlf true; }; }   && git fetch -q -f --update-head-ok ../vfx.bundle $B:refs/heads/$B && git symbolic-ref HEAD refs/heads/$B && git reset -q && cat .pkg_commit"
