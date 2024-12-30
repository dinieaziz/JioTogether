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

## API Specification
<ins>Input</ins>

- `image`
    - Image to be processed

- `lang`
    - Main language of image's textual information
    - Supported languages
        - `en`: English (default)
        - `ch`: Simplified Chinese (Mandarin)
        - `ms`: Malay
        - `ta`: Tamil

- `fields`
    - JSON object of fields, with a brief description of what each field represents (only certain fields are supported, with validation, to prevent arbitrary inputs)
    - Supported fields
        - `name`: Title or name of event
        - `description`: Brief description of the event
        - `start_date`: Start date of the event (DD-MM-YYYY)
        - `end_date`: End date of the event (DD-MM-YYYY)
        - `start_time`: Start time of the event (HH:MM, 24-hour clock)
        - `end_time`: End time of the event (HH:MM, 24-hour clock)
        - `location`: Name of the venue or location
        - `location_1`: First line of the venue’s address
        - `location_2`: Second line of the venue’s address
        - `postal`: Postal code of the venue
        - `relevant_tags`: Top five most relevant tags to categorise the event

<ins>Output</ins>

- `response`
    - JSON object of extracted fields
    
        Example:
        ```
            {
                "name": "Title or name of event",
                "description": "Brief description of the event",
                "start_date": "Start date of the event (DD-MM-YYYY)",
                "end_date": "End date of the event (DD-MM-YYYY)",
                "start_time": "Start time of the event (HH:MM, 24-hour clock)",
                "end_time": "End time of the event (HH:MM, 24-hour clock)",
                "location": "Name of the venue or location",
                "location_1": "First line of the venue’s address",
                "location_2": "Second line of the venue’s address",
                "postal": "Postal code of the venue",
                "relevant_tags": "Top five most relevant tags to categorise the event"
            }
        ```