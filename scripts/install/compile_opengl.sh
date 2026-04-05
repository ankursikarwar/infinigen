#!/bin/bash

set -e

cd ./infinigen/datagen/customgt

CONDA_PREFIX=$(conda run -n infinigen python -c "import sys; print(sys.prefix)")
cmake -S . -Bbuild -DCMAKE_C_COMPILER=/usr/bin/gcc -DCMAKE_BUILD_TYPE=Release \
  -DOPENGL_EGL_INCLUDE_DIR=${CONDA_PREFIX}/include \
  -DOPENGL_LIBRARIES=${CONDA_PREFIX}/lib \
  -DEGL_INCLUDE_DIR=${CONDA_PREFIX}/include \
  -DEGL_LIBRARIES=${CONDA_PREFIX}/lib \
  -DCMAKE_PREFIX_PATH=${CONDA_PREFIX}

cmake --build build --target all
./build/customgt -in x -dst_in x -out x --frame 0 --dst_frame 0
if [ $? -eq 0 ]; then
	echo "OpenGL/EGL ground truth is working."
else
	echo "WARNING: OpenGL/EGL is not supported on this machine. If you are running from a cluster head-node, this is likely not an issue."
fi
cd -
