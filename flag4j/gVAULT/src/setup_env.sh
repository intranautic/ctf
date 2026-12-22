#!/bin/bash
set -e
cd /home/folly/ctf/flag4j/gVAULT/src
rm -rf venv
pip3 install --quiet --user --break-system-packages grpcio grpcio-tools protobuf pycryptodome
python3 -m grpc_tools.protoc -I. --python_out=. --grpc_python_out=. vault.proto
python3 - <<'PY'
import grpc, Crypto, google.protobuf
print("grpc", grpc.__version__)
print("pycryptodome", Crypto.__version__)
print("protobuf", google.protobuf.__version__)
PY
