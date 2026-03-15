# MinerU API server for RAGFlow

This runs the [MinerU](https://github.com/opendatalab/MinerU) FastAPI server on **port 8886** so RAGFlow (in Docker) can use it as the MinerU PDF parser via `http://host.docker.internal:8886`.

## Quick start

```bash
./start-mineru-api.sh
```

Or in the background:

```bash
nohup ./start-mineru-api.sh > mineru-api.log 2>&1 &
```

## Already running

The server is currently **running in the background** (started by setup). Logs: `mineru-api.log`.

- **API docs:** http://127.0.0.1:8886/docs  
- **OpenAPI JSON:** http://127.0.0.1:8886/openapi.json  

## Stop / restart

```bash
pkill -f "mineru-api --host 0.0.0.0 --port 8886"
./start-mineru-api.sh   # start again
```

## RAGFlow

- In **Model providers**, MinerU should appear (auto-provisioned from `docker/.env`).
- In a dataset **Configuration → Ingestion pipeline**, set **PDF parser** to **MinerU**.

First PDF parse may be slow while MinerU downloads pipeline models (CPU-only by default).
