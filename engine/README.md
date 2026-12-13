# Local inference helpers (`engine/`)

FRIDAY is an **HTTP client** of an OpenAI-compatible inference server (for
example llama-server / llama.cpp, or any hosted API that speaks `/v1/chat/completions`).

Configure the harness with:

```bash
export LLM_BASE_URL=http://127.0.0.1:8080/v1
# aliases: OPENAI_BASE_URL, LLAMA_SERVER_URL
```

This directory is **optional**. It holds a local `models.ini` mirror and scripts
to start llama-server on your own machine. Weights live wherever you set
`MODELS_DIR` / `FRIDAY_MODELS_DIR` (default `/var/lib/friday/models`).

```
engine/
├── models.ini
├── workstation.env
├── bin/          # llama-up.sh, llama-down.sh, preflight.sh, …
├── systemd/      # optional user unit; edit WorkingDirectory
└── README.md
```

Presets are starting points for a discrete GPU with roughly 12 GB VRAM. Tune
threads, offload, and context for your hardware. Health check:

```bash
curl -s http://127.0.0.1:8080/health
```
