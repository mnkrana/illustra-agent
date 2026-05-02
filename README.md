# Illustra TypeScript Agent

A TypeScript implementation of the Illustra AI Image Generation Agent using LangChain and the A2A (Agent-to-Agent) protocol. Deployed as a Cloud Run service.

## Features

- **LangChain Integration**: Uses Google Gemini with tool-calling capabilities
- **Stability AI**: Generates high-quality images using Stable Diffusion XL
- **A2A Protocol**: Implements Agent Card discovery and JSON-RPC messaging
- **A2UI Support**: Returns image responses in A2UI format with GCS URLs
- **GCS Storage**: Uploads generated images to Google Cloud Storage
- **CORS Enabled**: Ready for direct frontend integration

## Prerequisites

- [Bun](https://bun.sh) runtime
- Google Cloud project with GCS bucket
- Stability AI API key
- Google Gemini API key

## Quick Start

1. **Clone and install**:
   ```bash
   git clone https://github.com/mnkrana/illustra-ts.git
   cd illustra-ts
   bun install
   ```

2. **Set up environment variables**:
   Create a `.env` file:
   ```env
   GEMINI_API_KEY=your_gemini_api_key
   STABILITY_API_KEY=your_stability_api_key
   GCS_BUCKET_NAME=illustra
   GOOGLE_CLOUD_PROJECT=your_project_id
   ```

3. **Run locally**:
   ```bash
   bun run src/index.ts
   ```
   Server starts on `http://localhost:8080`

## API Endpoints

- `GET /health` - Health check
- `GET /.well-known/agent-card.json` - A2A Agent Card discovery
- `POST /a2a/invoke` - A2A JSON-RPC endpoint

### Example: Generate Image

```bash
curl -X POST http://localhost:8080/a2a/invoke \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "message/send",
    "params": {
      "message": {
        "role": "user",
        "parts": [{"type": "text", "text": "A cute cat"}]
      }
    }
  }'
```

Response (A2UI format):
```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "result": {
    "role": "assistant",
    "parts": [{
      "kind": "data",
      "data": {
        "type": "Image",
        "props": {
          "url": "https://storage.googleapis.com/illustra/images/1234567890.png",
          "alt": "A cute cat"
        }
      }
    }],
    "messageId": "uuid"
  }
}
```

## Project Structure

```
illustra-ts/
├── src/
│   ├── index.ts                    # Entry point
│   ├── a2a/
│   │   └── server.ts              # A2A server with CORS
│   ├── agent/
│   │   ├── illustra_agent.ts      # LangChain agent
│   │   └── tools/
│   │       └── stability_tool.ts  # Stability AI tool
│   └── utils/
│       └── storage.ts             # GCS upload utility
├── package.json
├── Dockerfile
└── .gcloudignore
```

## Environment Variables

| Variable | Required | Description |
|----------|----------|-------------|
| `GEMINI_API_KEY` | Yes | Google Gemini API key |
| `STABILITY_API_KEY` | Yes | Stability AI API key |
| `GCS_BUCKET_NAME` | Yes | GCS bucket for image storage |
| `GOOGLE_CLOUD_PROJECT` | Yes | GCP project ID |
| `PORT` | No | Server port (default: 8080, set by Cloud Run) |

## Deployment

Deploy to Google Cloud Run:

```bash
gcloud run deploy illustra-ts \
  --source . \
  --region asia-south1 \
  --port 8080 \
  --timeout=300 \
  --allow-unauthenticated \
  --set-env-vars="GCS_BUCKET_NAME=illustra,GOOGLE_CLOUD_PROJECT=your_project_id" \
  --set-secrets="GEMINI_API_KEY=gemini-api-key:latest,STABILITY_API_KEY=stability-api-key:latest"
```

## Architecture

```
User → Illustra UI (Express + Tailwind)
         ↓ /api/generate
       Illustra Agent (LangChain + Gemini)
         ↓ tool call
       Stability AI (image generation)
         ↓ upload
       GCS Bucket → Public URL
```

## Related Projects

- [Illustra UI](https://github.com/mnkrana/illustra-ui) - Web interface for this agent

## License

MIT
