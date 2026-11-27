#!/bin/bash
# VeriFix toolchain di DGX, tanpa sudo, semua di ~/vfx (hapus: rm -rf ~/vfx)
set -euo pipefail
P=$HOME/vfx/local; B=$HOME/vfx/build; mkdir -p $P $B; export PATH=$P/bin:$PATH
cd $B
if [ ! -x $P/bin/gperf ]; then
  wget -q https://ftp.gnu.org/gnu/gperf/gperf-3.1.tar.gz && tar xzf gperf-3.1.tar.gz
  (cd gperf-3.1 && ./configure --prefix=$P >/dev/null && make -j16 >/dev/null && make install >/dev/null)
fi
echo "gperf: $(gperf --version | head -1)"
if [ ! -x $P/bin/iverilog ]; then
  rm -rf iverilog; git clone -q --depth 1 -b v13_0 https://github.com/steveicarus/iverilog.git
  (cd iverilog && sh autoconf.sh >/dev/null 2>&1 && ./configure --prefix=$P >/dev/null && make -j16 >/dev/null 2>&1 && make install >/dev/null)
fi
echo "iverilog: $(iverilog -V 2>&1 | head -1)"
if [ ! -x $P/bin/yosys ]; then
  rm -rf yosys; git clone -q --depth 1 -b v0.66 --recurse-submodules --shallow-submodules https://github.com/YosysHQ/yosys.git
  cd yosys
  make config-gcc >/dev/null
  # FlexLexer.h tidak ada di DGX (libfl-dev tidak terpasang): ambil dari source flex 2.6.4 (= flex di DGX).
  if [ ! -f $P/include/FlexLexer.h ]; then
    (cd $B && wget -q https://github.com/westes/flex/releases/download/v2.6.4/flex-2.6.4.tar.gz && tar xzf flex-2.6.4.tar.gz flex-2.6.4/src/FlexLexer.h)
    mkdir -p $P/include && cp $B/flex-2.6.4/src/FlexLexer.h $P/include/
  fi
  echo "CXXFLAGS += -I$P/include" >> Makefile.conf
  printf 'ENABLE_ABC := 0\nENABLE_TCL := 0\nENABLE_READLINE := 0\nENABLE_PLUGINS := 0\nENABLE_ZLIB := 1\nPREFIX := %s\n' "$P" >> Makefile.conf
  make -j16 >/dev/null 2>&1 && make install >/dev/null
  cd ..
fi
echo "yosys: $(yosys -V)"
du -sh $HOME/vfx
python3 -m venv $HOME/vfx/venv && $HOME/vfx/venv/bin/pip -q install pytest python-dotenv openai==2.20.0
echo BUILD_DONE
