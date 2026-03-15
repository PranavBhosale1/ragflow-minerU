# RAGFlow + MinerU Integration

This repository contains **RAGFlow** (an open-source RAG engine) and **MinerU** (a PDF parsing toolkit), combined with custom integration so RAGFlow can use MinerU as a PDF parser for document ingestion.

---

## What Is in This Repo

| Directory | Description |
|-----------|-------------|
| **`ragflow/`** | Full [RAGFlow](https://github.com/infiniflow/ragflow) codebase with MinerU integration added (parser, UI, and MinerU API server tooling). |
| **`MinerU/`** | Full [MinerU](https://github.com/opendatalab/MinerU) codebase (layout analysis, OCR, PDF-to-structure pipeline). |

Both projects are included so you can run RAGFlow with MinerU as a backend without managing two separate repositories.

---

## What Has Been Done (Integration Summary)

### 1. **MinerU parser in RAGFlow**

- **`ragflow/deepdoc/parser/mineru_parser.py`**  
  - New parser that uses MinerU for PDF layout analysis and structure extraction.
  - Supports:
    - **Local MinerU**: run MinerU in the same environment as RAGFlow.
    - **MinerU API**: run MinerU as a separate service (e.g. `tools/mineru-server`) and call it over HTTP.
  - Maps MinerU output (text, tables, images, equations, code, lists) into RAGFlow’s chunking pipeline.
  - Language mapping from RAGFlow language settings to MinerU’s OCR/layout options.

### 2. **MinerU in the RAGFlow UI**

- **`ragflow/web/src/pages/user-setting/setting-model/modal/mineru-modal/index.tsx`**  
  - Settings modal for configuring the MinerU integration (e.g. API URL, backend type).
  - Allows users to enable MinerU and point RAGFlow at a local or remote MinerU instance.

### 3. **MinerU API server for Docker / remote use**

- **`ragflow/tools/mineru-server/`**  
  - Scripts and docs to run MinerU as a FastAPI server (default port **8886**).
  - RAGFlow in Docker can use it via `http://host.docker.internal:8886`.
  - See `ragflow/tools/mineru-server/README.md` and `start-mineru-api.sh` for how to start and stop the server.

### 4. **Configuration**

- **`ragflow/docker/.env`**  
  - Env vars used to auto-provision MinerU in the UI and to configure the MinerU API base URL when running in Docker.

### 5. **Documentation**

- **`ragflow/docs/guides/dataset/atlas_tables_flowcharts_settings.md`**  
  - Guide for dataset settings (e.g. tables, flowcharts) that relate to how MinerU and other parsers are used.

---

## How It Works

1. **RAGFlow** ingests documents (e.g. PDFs) using a configurable pipeline. One of the parser options is **MinerU**.
2. When MinerU is selected:
   - **Local**: RAGFlow calls the MinerU Python API in-process.
   - **API**: RAGFlow sends the PDF (or URL) to the MinerU server (e.g. `http://host.docker.internal:8886`), which runs the MinerU pipeline and returns structured content (text, tables, images, etc.).
3. **MinerU** does layout detection, OCR, and structure extraction; **RAGFlow** then chunks and indexes the result for retrieval and RAG.

So: MinerU = “understand PDF layout and content”; RAGFlow = “index and query that content with RAG.”

---

## How to Use This Repository

### Option A: Run RAGFlow with MinerU API (recommended for Docker)

1. **Start MinerU API** (from this repo):
   ```bash
   cd MinerU
   # install deps, then e.g. run the server (see MinerU docs and ragflow/tools/mineru-server)
   ```
   Or use the helper in RAGFlow:
   ```bash
   cd ragflow/tools/mineru-server
   ./start-mineru-api.sh
   ```
2. **Start RAGFlow** (see `ragflow/README.md` and `ragflow/docker/`).  
   Ensure `docker/.env` (or your env) has the MinerU API URL (e.g. `http://host.docker.internal:8886`).
3. In RAGFlow UI: **Model providers** → MinerU settings; in the **dataset**, set the PDF parser to **MinerU**.

### Option B: Run RAGFlow with local MinerU

1. Install both RAGFlow and MinerU in the same environment (e.g. same venv or container).
2. In RAGFlow, set MinerU backend to “local” and configure paths if needed.
3. In the dataset, choose the MinerU parser for PDF ingestion.

### Building / developing

- **RAGFlow**: follow `ragflow/README.md`, `ragflow/CLAUDE.md`, and `ragflow/AGENTS.md` (backend: `uv`, Docker; frontend: `web/`).
- **MinerU**: follow `MinerU/README.md` and MinerU’s own install/run instructions.

---

## Repository Layout (high level)

```
ragflow-minerU/
├── README.md          ← this file
├── ragflow/           ← RAGFlow + MinerU integration
│   ├── deepdoc/parser/mineru_parser.py
│   ├── web/.../mineru-modal/
│   ├── tools/mineru-server/
│   ├── docker/
│   └── ...
└── MinerU/            ← MinerU project
    ├── mineru/
    ├── projects/
    └── ...
```

---

## Licenses and upstream

- **RAGFlow**: see `ragflow/LICENSE` (Apache-2.0).
- **MinerU**: see `MinerU/LICENSE.md` and `MinerU/MinerU_CLA.md`.

This repo is a combined snapshot with integration code; upstreams are [infiniflow/ragflow](https://github.com/infiniflow/ragflow) and [opendatalab/MinerU](https://github.com/opendatalab/MinerU).
