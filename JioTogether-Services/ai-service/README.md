# AI Service

## Sub-Tasks
1. OCR
    - Extract text from image
2. Structured Information Extraction
    - Extract structured information from text, for requested fields
3. Topic Modelling
    - Derive relevant categories or topics for a given text
4. Post-Processing
    - Clean up output before returning response
5. Translation

## Metrics
- Accuracy
- Inference time

## Quick-Start Guide
1. Install [Ollama](https://ollama.com/download) locally, for Mac just use `brew install ollama`
2. Pull the `llama3.2-vision` model by running `ollama pull llama3.2-vision` on a command line
3. Install the `ollama` Python library by running `pip install ollama`