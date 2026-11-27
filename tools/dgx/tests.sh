#!/bin/bash
cd ~/vfx/VeriFix && export PATH=$HOME/vfx/local/bin:$PATH
~/vfx/venv/bin/python -m pytest tests -q -x --no-header -p no:cacheprovider 2>&1 | tail -30
echo TESTS_DONE
