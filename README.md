# Phantasma Docker Stack

This repository provides a complete Docker-based environment for running the  
[Phantasma](https://github.com/upmferraz/phantasma) assistant, including
additional services and integrations:

- **Phantasma** (Git submodule)
- **SearxNG** (internal search engine)
- **API Test Page**
- **Integration with Ollama running on the host**
- **Intel GPU support** via `/dev/dri`
- **PipeWire audio support** via `/dev/snd`

The `phantasma/` directory is a **Git submodule** pointing to the upstream
project. All infrastructure (Dockerfile, docker-compose, configs, test tools)
lives in this repository.

---

## 📁 Project Structure

```
phantasma-docker/
│
├── docker-compose.yml        # Full stack orchestration
├── Dockerfile                # Phantasma image build
├── test-api/                 # Simple API test web page
│   └── index.html
│
└── phantasma/                # Git submodule (upstream source code)
    ├── assistant.py
    ├── config-example.py
    ├── skills/
    └── ...
```

---

## 🚀 Getting Started

### 1) Clone with submodules

```bash
git clone --recurse-submodules https://github.com/<your-user>/phantasma-docker.git
cd phantasma-docker
```

If you cloned without submodules:

```bash
git submodule update --init --recursive
```

---

### 2) Build and start the stack

```bash
docker compose build
docker compose up -d
```

---

## 🔍 Services Overview

### 🧠 Phantasma
The main assistant. It connects to:

- **Ollama** → running on the host (`localhost:11434`)
- **SearxNG** → running inside Docker

---

### 🔍 SearxNG (Search Engine)
Private metasearch engine.

Open in browser:

**http://localhost:8080**

---

### 🧪 API Test Page
A simple HTML page to quickly verify connections to SearxNG and Ollama:

**http://localhost:8088**

---

## 🤖 Integrating with Ollama (host)

Phantasma expects Ollama to be running on your system.

Test connection:

```bash
curl http://localhost:11434/api/tags
```

Install any model:

```bash
ollama pull llama3
```

---

## 🔄 Updating the Phantasma Submodule

To pull changes from upstream:

```bash
cd phantasma
git pull
cd ..
git add phantasma
git commit -m "Update Phantasma submodule"
git push
```

Automatic update:

```bash
git submodule update --remote --merge
git commit -am "Update submodule"
git push
```

---

## 🧰 Requirements

- Docker ≥ 24  
- Docker Compose plugin  
- Ollama installed on the host (recommended)  
- PipeWire + PulseAudio (for wake word and microphone input)

---

## 🐧 Linux Notes

- `/dev/snd` is passed for microphone access  
- `/dev/dri` is passed for Intel GPU acceleration  
- PipeWire socket is mounted from:  
  `/run/user/1000/pulse/native`

---

## 📜 License

This repository only contains Docker infrastructure and helper files.  
All Phantasma source code is owned by the original upstream repository.

---

## ✨ Credits

- [Phantasma](https://github.com/upmferraz/phantasma)  
- [SearxNG](https://github.com/searxng/searxng)  
- [Ollama](https://ollama.com/)


