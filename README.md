# offline-dictate

**offline-dictate** is a small, Unix-native workflow for **local, offline voice dictation**
using `whisper.cpp`.

[Screencast from 2026-01-03 12-18-45.webm](https://github.com/user-attachments/assets/bdb40b65-f505-47d4-be0f-665cdea0f807)


It is designed for thinking out loud, journaling, research ideation, and long-form speech
capture — without cloud services, accounts, or silent data loss.

The philosophy is simple:

> Record locally.  
> Transcribe offline.  
> Print what was heard.  
> Append everything to disk.

No magic. No streaming illusions. No network.

---

## What this is

- Offline voice dictation
- Immediate, on-screen transcription (chunk by chunk)
- Append-only transcript on disk
- Privacy-first, fully local
- Unix-style: one script, one responsibility

---

## What this is *not*

- Not a real-time conversational assistant
- Not a cloud voice UX
- Not word-by-word live streaming
- Not hiding buffering or failures

This tool prioritizes **truthful capture** over polish.

---

## A quick look

Here’s what using `offline-dictate` looks like in practice:

```text
andrew@rebellion:~/offline-dictate$ ./dictate.sh

Starting dictation.
Press CTRL-C to stop.


[2026-01-03 11:54:04]
[00:00:00.000 --> 00:00:05.500]   Hello, this may be a small step for Andrew.

[2026-01-03 11:54:11]
[00:00:00.000 --> 00:00:06.000]   But a big leap to local offline dictation.

[2026-01-03 11:54:18]
[00:00:00.000 --> 00:00:04.720]   ending conversation.
```

Each chunk is:

* recorded locally
* transcribed offline
* printed immediately
* appended to a file on disk

---

## How it works (conceptual)

```
microphone
  ↓
short audio chunk (≈ 6 seconds)
  ↓
offline transcription (whisper.cpp)
  ↓
printed to terminal
  ↓
appended to dialogue.txt
```

Chunks are intentional: they define safe commit boundaries for a batch ASR model.

---

## System requirements

Tested and developed on:

* Ubuntu 20.04 / 22.04 LTS
* Bash
* x86_64 CPU (AVX / AVX2 recommended)
* Optional NVIDIA GPU (CPU-only works)

This project assumes a **local build of `whisper.cpp`**.

---

## Dependencies

Install required system packages:

```bash
sudo apt update
sudo apt install -y \
  git \
  build-essential \
  cmake \
  pkg-config \
  alsa-utils
```

Notes:

* `alsa-utils` provides `arecord`
* `cmake` is required to build `whisper.cpp`
* No Python is required

---

## Build whisper.cpp (required)

Clone `whisper.cpp` (recommended location: `~/whisper.cpp`):

```bash
cd ~
git clone https://github.com/ggerganov/whisper.cpp
cd whisper.cpp
```

Build (CPU default):

```bash
make -j
```

This produces:

```text
build/bin/whisper-cli
```

### Optional: GPU acceleration

If you have CUDA installed and want GPU support, follow the `whisper.cpp` CUDA instructions:

[https://github.com/ggerganov/whisper.cpp#cuda](https://github.com/ggerganov/whisper.cpp#cuda)

`offline-dictate` works **without GPU**.

---

## Download a Whisper model

From inside the `whisper.cpp` directory:

```bash
cd ~/whisper.cpp
bash models/download-ggml-model.sh base.en
```

This downloads:

```text
models/ggml-base.en.bin
```

This is the default model expected by `dictate.sh`.

You may use larger models (`small`, `medium`) at the cost of speed.

---

## Install offline-dictate

Clone this repository:

```bash
cd ~
git clone https://github.com/<your-username>/offline-dictate
cd offline-dictate
chmod +x dictate.sh
```

No installer is required.

---

## Optional: run as a command (`dictate`)

To run dictation with a single word, add this to your `~/.bashrc`:

```bash
alias dictate="$HOME/offline-dictate/dictate.sh"
```

Reload your shell:

```bash
source ~/.bashrc
```

Now you can start dictation with:

```bash
dictate
```

---

## Where transcripts are stored

At runtime, files are created automatically:

```text
~/dictation/
├── dialogue.txt   # append-only transcript
└── chunk.wav      # temporary audio buffer
```

All transcriptions are appended to:

```
~/dictation/dialogue.txt
```

You can open or process it however you like:

```bash
cat ~/dictation/dialogue.txt
less ~/dictation/dialogue.txt
```

---

## Data format

Each chunk is timestamped with wall-clock time, followed by Whisper’s internal
(relative) timestamps:

```text
[2026-01-03 12:14:07]
[00:00:00.000 --> 00:00:05.200]   I want to start a long monologue about Simulacra and Simulation.
```

---

## Privacy

* No audio or text leaves your machine
* No telemetry
* No accounts
* No network calls

You own your data.

---

## Limitations (by design)

* Chunk-based transcription (not true streaming)
* No context carry-over between chunks
* Occasional repetition at chunk boundaries

These tradeoffs are chosen deliberately for robustness and offline guarantees.

---

## Powered by

* `whisper.cpp` — [https://github.com/ggerganov/whisper.cpp](https://github.com/ggerganov/whisper.cpp)

This project wraps a workflow around Whisper; it does not modify or redistribute
the model or weights.

---

## License

MIT


