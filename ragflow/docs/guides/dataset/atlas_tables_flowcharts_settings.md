# Recommended settings for tables & flowcharts (e.g. Atlas dataset)

Use these settings when your documents contain **tables** and **flowcharts** to maximise RAG recall and answer quality.

## Ingestion pipeline (Configuration)

| Setting | Recommended | Why |
|--------|-------------|-----|
| **PDF parser** | MinerU (e.g. mineru-from-env-1) | Keeps layout, extracts tables and formulas. |
| **Parse method** | auto | Lets MinerU choose txt vs OCR per page. |
| **Language** | English | Match your doc language for OCR. |
| **Formula recognition** | **ON** | Keeps formulas and diagram labels. |
| **Table recognition** | **ON** | Essential for tables. |
| **Recommended chunk size** | **512** or **768** | 512 is default; 768 keeps more table/flow context in one chunk. |
| **Image & table context window** | **256** (max in UI) | Adds ~256 tokens of text above/below each image/table into that chunk so retrieval finds charts when the user asks with describing text. Critical for “recall by context.” |
| **Overlapped percent** | **10**–**15%** | Avoids cutting in the middle of a table or flowchart; improves continuity. |
| **Child chunks used for retrieval** | Optional | Can help with finer-grained matches. |
| **Delimiter** | `\n` | Keep default unless you need different sentence/paragraph splits. |

## Summary

- **MinerU options:** Formula recognition **ON**, Table recognition **ON**.
- **Image & table context window:** Set to **256** (slider max) so each image/table chunk includes surrounding text.
- **Overlapped percent:** Set to **10** or **15** (depending on whether the slider is 0–30 or 0–30%).
- **Chunk size:** **512** (default) or **768** for slightly larger, table-friendly chunks.

After changing these, **Save** configuration. Re-parse or re-ingest documents so new chunks use the new settings.

## Troubleshooting: “The answer is not found” or wrong chunk for table questions

If the chunk list shows the right table (e.g. the “overview table of the numbering system”) but chat answers with “not found” or a different chunk, retrieval is not matching your question to that table chunk.

**Cause:** The table chunk was built **without** the surrounding text (e.g. the “Overview” heading and “These numbers need to be reserved…”). So the chunk’s embedding is mostly table cells (Start, End, Purpose, etc.) and does not match phrases like “overview table” or “numbering system” well.

**Fix:**

1. In the **dataset Configuration**, set **Image & table context window** to **256** (or at least 128). This adds the text above and below each table into that chunk so retrieval can match by that context.
2. **Save** the configuration.
3. **Re-parse** the document (e.g. “Way of working.pdf”): delete and re-upload, or use “Re-parse” if available. Chunks are created at parse time; changing the setting alone does not update existing chunks.

After re-parsing, questions like “Give me the overview table of the numbering system” or “numbering system from Way of working” should retrieve the correct table chunk.
