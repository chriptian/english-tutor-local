# Local AI English Tutor

A fully local, voice-enabled English tutor running on Mac M4 with no cloud dependencies and no ongoing costs.

**Stack:** Ollama + Hermes3 + Open WebUI + Kokoro TTS

## What it does

- Conversational English tutor with a custom persona ("Alex")
- Voice input via browser microphone
- Natural voice responses via Kokoro TTS (no robotic browser TTS)
- Corrections after every few exchanges — focused on clarity, not grammar drills
- Session modes: casual, technical, business, challenge, interview simulation
- 100% local — no API keys, no subscriptions, no data leaving your machine

## Architecture

```
  [Browser] → localhost:3000
       │
  ┌────▼──────────────────────────────────────────┐
  │              Docker Desktop                   │
  │                                               │
  │  ┌─────────────────┐    ┌──────────────────┐  │
  │  │   open-webui    │───►│   kokoro TTS     │  │
  │  │   :8080 int     │    │   :8880          │  │
  │  │   :3000 ext     │    │   voice: af_heart│  │
  │  └────────┬────────┘    └──────────────────┘  │
  └───────────┼───────────────────────────────────┘
              │ host.docker.internal:11434
       ┌──────▼──────┐
       │   Ollama    │  ← native, Metal GPU acceleration
       │  (host)     │
       │ english-    │
       │ tutor model │
       └─────────────┘
```

## Requirements

- Mac M4 (tested) — any Mac with Apple Silicon should work
- [Ollama](https://ollama.com) installed natively
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- ~6 GB free disk space for models and images

## Quick Start

**1. Install Ollama and pull the base model**
```bash
brew install ollama
ollama pull hermes3
```

**2. Clone this repo and build the tutor model**
```bash
git clone https://github.com/chriptian/english-tutor-local
cd english-tutor-local
ollama create english-tutor -f Modelfile
```

**3. Start the stack**
```bash
docker compose up -d
```

**4. Open your browser**
```
http://localhost:3000
```

Create a local account, select the `english-tutor` model, and start talking.

## Session Modes

Start your message with the mode to set the tone:

| Mode | Use case |
|---|---|
| `[casual]` | Warm-up, daily conversation |
| `[technical]` | APIs, databases, systems, automation |
| `[business]` | Clients, proposals, pricing, pitching |
| `[challenge]` | Push above comfort zone |
| `[interview]` | Simulated technical job interview |

## Managing the Stack

```bash
docker compose up -d    # start
docker compose down     # stop
docker compose ps       # status
docker compose logs -f  # live logs
```

## Available Voices

Kokoro TTS voices — change in Open WebUI Settings → Audio:

| Voice | Style |
|---|---|
| `af_heart` | Female, warm (default) |
| `am_michael` | Male, natural |
| `bf_emma` | Female, British accent |
| `am_liam` | Male, young |
