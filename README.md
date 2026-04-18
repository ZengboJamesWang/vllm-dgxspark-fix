# vLLM DGX Spark Fix

**Fix for the `libcudart.so.12` error when running vLLM cu130-nightly on NVIDIA DGX Spark.**

## The Problem

The rolling `vllm/vllm-openai:cu130-nightly` Docker tag recently broke on DGX Spark with:

```
ImportError: libcudart.so.12: cannot open shared object file: No such file or directory
```

**Why:** A newer nightly build ships a broken `nixl_ep` library that depends on CUDA 12 runtime, but the container image only includes CUDA 13.

## The Fix

Pin your Dockerfile to a **known-good image digest** instead of the rolling tag:

```dockerfile
FROM vllm/vllm-openai@sha256:a6cb8f72c66a419f2a7bf62e975ca0ba33dd4097b6b26858d166647c4cf4ba1f
```

This digest points to the last working cu130-nightly build before the breakage.

## Quick Start

```bash
# Clone this repo
git clone https://github.com/yourusername/vllm-dgxspark-fix.git
cd vllm-dgxspark-fix

# Edit docker-compose.yml to point to your model
# Then build and run
docker compose up -d --build

# Test
curl http://localhost:8000/v1/models
```

## Files

- `Dockerfile` - Pinned vLLM image with pandas pre-installed
- `docker-compose.yml` - Production-ready compose with GPU support
- `README.md` - This file

## Why This Deserves Its Own Repo

1. **Common issue** - Anyone using DGX Spark with vLLM nightly will hit this
2. **Non-obvious fix** - Requires knowing the exact working digest from git history
3. **Rolling tag risk** - The `cu130-nightly` tag can break again at any time
4. **Save hours** - This repo gives you a working setup in minutes, not hours of debugging

## Notes

- Port `8000` is used by default (change in `docker-compose.yml` if needed)
- Lower `--gpu-memory-utilization` if you get out-of-memory errors
- No `runtime: nvidia` needed on newer Docker with CDI support

## License

MIT - Use freely for your DGX Spark deployments.
