# Illustra-ts: Image Generation Agent (TypeScript)

A TypeScript-based image generation agent using **LangChain.js** with native **A2A Protocol** and **A2UI** support via `@a2a-js/sdk`.

## Features

- **Image Generation**: Uses Stability AI to generate images from text prompts
- **LangChain Agent**: Simplified agent orchestration with `createAgent`
- **A2A Protocol**: Native Agent-to-Agent communication via `@a2a-js/sdk`
- **A2UI Support**: Generates rich UI responses using A2UI JSON format
- **No Proxy Needed**: Unlike the Go version, this uses standard A2A SDK
- **Bun Runtime**: Fast TypeScript execution with native Bun support

## Prerequisites

- **Bun** (v1.0.0+) - Fast TypeScript runtime
- **Google API Key** (Gemini)
- **Stability AI API Key**
- **Google Cloud Storage bucket**

## Setup

```bash
# Install dependencies
bun install

# Configure environment
cp .env.example .env  # Or copy from illustra/.env
# Edit .env with your API keys
```

## Environment Variables

Create a `.env` file with:

```
GOOGLE_API_KEY=your_gemini_api_key
STABILITY_KEY=your_stability_ai_key
GCS_BUCKET_NAME=your_gcs_bucket_name
PORT=8080  # Optional, defaults to 8080
```

## Running Locally

### Start the A2A Server

```bash
bun src/index.ts
```

The server will start on `http://localhost:8080` with:
- A2A JSON-RPC endpoint: `http://localhost:8080/a2a/invoke`
- Agent Card discovery: `http://localhost:8080/.well-known/agent-card.json`
- Health check: `http://localhost:8080/health`

## Testing

### Test Normal API (Health & Discovery)

```bash
./test.sh
```

This will:
1. Check server health
2. Fetch Agent Card (A2A discovery)

### Test A2A Protocol

```bash
./test-a2a.sh
```

This will:
1. Fetch the Agent Card
2. Send an A2A message to generate an image
3. Verify A2UI extension in response
4. Display the generated image URL

## Project Structure

```
illustra-ts/
├── src/
│   ├── index.ts                # Entry point - starts A2A server
│   ├── agent/
│   │   ├── index.ts             # Agent exports
│   │   ├── illustra_agent.ts    # LangChain agent definition
│   │   └── tools/
│   │       └── stability_tool.ts  # Stability AI image generation tool
│   ├── a2a/
│   │   ├── agent_card.ts        # A2A AgentCard definition
│   │   ├── executor.ts          # AgentExecutor wrapping LangChain
│   │   └── server.ts            # A2A Express server setup
│   └── utils/
│       ├── env.ts               # Environment variable loading
│       └── a2ui.ts             # A2UI extension helpers
├── .env                        # Environment variables (copied from illustra/)
├── package.json                 # Dependencies (Bun format)
├── tsconfig.json                # TypeScript configuration
├── biome.json                  # Linter configuration
├── bun.lock                    # Bun lockfile
├── Makefile                    # Cloud Run deployment
├── test.sh                     # Normal API test script
├── test-a2a.sh                # A2A protocol test script
└── README.md                  # This file
```

## Key Dependencies

- **@langchain/core**: Core LangChain abstractions
- **@langchain/google-genai**: Google Gemini integration
- **zod**: Schema validation for tool definitions
- **dotenv**: Environment variable management
- **@a2a-js/sdk**: A2A Protocol SDK
- **express**: Web server framework
- **uuid**: Unique ID generation

## Comparison with Other Versions

| Feature | Go (`illustra/`) | Python (`illustra-py/`) | TypeScript (`illustra-ts`) |
|---------|-------------------|------------------------|---------------------------|
| Framework | ADK-Go + custom proxy | ADK-Python | **LangChain.js** |
| A2A Support | Via custom proxy (309 lines) | Native in ADK | **@a2a-js/sdk** (standard) |
| A2UI Support | Manual in proxy | Via a2ui-agent-sdk | **Native in LangChain** |
| Code Complexity | ~400 lines + proxy | ~150 lines | **~200 lines** |
| Runtime | Go binary | Python venv | **Bun (fast)** |

## Deployment

### Deploy to Google Cloud Run

```bash
make deploy
```

This deploys the agent to Cloud Run with:
- Region: `asia-south1`
- Public access (`--allow-unauthenticated`)
- Environment variables from `.env`

## A2A Protocol Usage

### Discover Agent

```bash
curl http://localhost:8080/.well-known/agent-card.json
```

### Send A2A Message (JSON-RPC)

```bash
curl -X POST http://localhost:8080/a2a/invoke \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "method": "message/send",
    "params": {
      "message": {
        "messageId": "msg-001",
        "role": "user",
        "parts": [{"kind": "text", "text": "a beautiful sunset over the ocean"}]
      }
    },
    "id": 1
  }'
```

## License

Apache License 2.0
