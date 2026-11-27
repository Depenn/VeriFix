> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Masalah CUDA 9 Nov ini tidak muncul lagi per 25 Nov (`nvidia-smi` normal, FACTS §6d), dan run F1–F6 memakai Ollama DGX. Setup DGX sekarang: `Documentation/DGX/Pelaksanaan.md`.

# GPU issue on DGX Spark (`peta1`)

Reported by account `s111310521`. Observed on November 9, 2026, around 22:30 machine time.

## The problem

**CUDA is not available on the machine, even in a new container.** The shared Ollama service is therefore running models on the CPU, at about 0.5 tokens per second.

```text
Expected:   Ollama ───────► GPU (GB10)

Actual:     Ollama ───X───  GPU (GB10)   CUDA fails to initialize
              │
              └───────────► CPU          about 0.5 tokens/second
```

## What I saw

| Check | Result |
|---|---|
| New container with `--gpus=all` (`nvcr.io/nvidia/pytorch:26.04-py3`) | `torch.cuda.is_available()` is `False`: "No CUDA GPUs are available" |
| `nvidia-smi` on the host | `ERR!` in the Fan and MIG fields, memory usage "Not Supported", 85°C |
| `nvidia-smi -L` inside the Ollama container | GB10 is still listed |
| Ollama `/api/ps` with `qwen3.8:latest` loaded | `size_vram: 0` |

## What this rules out

| Possible cause | Why it is unlikely |
|---|---|
| Ollama container has no GPU access | Its configuration requests all GPUs (`DeviceRequests: Count -1`) |
| Only the Ollama container is affected | A new container fails in the same way |
| Memory is full | 79 GB of 121 GB was available, and the error is not "out of memory" |

## Timeline

| Time | Event |
|---|---|
| Around Oct 21 | Ollama logs show full GPU offload (`offloaded 66/66 layers to GPU`) |
| Nov 8, about 07:28 UTC | Machine boot, and the Ollama container started at about the same time |
| Nov 9, about 22:30 machine time | CUDA failure observed |

## What I could not determine

The root cause is unknown. A search of recent kernel logs for `NVRM` or `Xid` returned nothing from my account, but my account may not have permission to read them.

## How to reproduce

```bash
docker run --rm --gpus=all --entrypoint python nvcr.io/nvidia/pytorch:26.04-py3 \
  -c "import torch; print(torch.cuda.is_available())"

nvidia-smi

# Shows size_vram while a model is loaded
curl -s localhost:11434/api/ps
```

## What I changed on the machine

I did not restart or modify any shared container. I only ran read-only checks, one temporary container that removed itself after the test, and a few test requests to Ollama.
