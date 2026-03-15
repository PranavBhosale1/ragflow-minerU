#!/usr/bin/env bash
# Start MinerU FastAPI server for RAGFlow (listens on 0.0.0.0:8886).
# From RAGFlow Docker, use http://host.docker.internal:8886 as MINERU_APISERVER.

set -e
cd "$(dirname "$0")"
source .venv/bin/activate
exec mineru-api --host 0.0.0.0 --port 8886
