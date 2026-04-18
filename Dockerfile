FROM vllm/vllm-openai@sha256:a6cb8f72c66a419f2a7bf62e975ca0ba33dd4097b6b26858d166647c4cf4ba1f

# Install any additional packages you need
RUN pip install --no-cache-dir pandas
