# konflux-ci/llm-compressor

A rebuild of [vllm-project/llm-compressor](https://github.com/vllm-project/llm-compressor) available at [quay.io/konflux-ci/ai-sig/llm-compressor:latest](https://quay.io/konflux-ci/ai-sig/llm-compressor).

Rebuild the python requirements files with:

```
$ pip install pip-tools pybuild-deps
$ pip-compile --generate-hashes requirements.in build-requirements.in -o requirements.txt
$ pybuild-deps compile --generate-hashes requirements.txt -o build-requirements.txt
```
