This repository contains small LLM benchmarks to analyse long text in English and Norwegian language.

Text file like pg11.txt contains user task (first lines) and long text.

Files output_*** with result outputs. 

How to run and repeat 10 times:

```
export LLM_API_KEY=sk-..real..or..placeholder..key...

for i in {0..9}; do echo -n "TEST: ${i} "; bash llm_benchmark_wonderland.sh http://127.0.0.1/v1/chat/completions deepseek-ai/DeepSeek-V4-Flash-0731; done
```

```
export LLM_API_KEY=sk-..real..or..placeholder..key...

for i in {0..9}; do echo -n "TEST: ${i} "; bash llm_benchmark_norsk_it_hjelp.sh http://127.0.0.1:8888/v1/chat/completions unsloth/gemma-4-26B-A4B-it-qat-GGUF:UD-Q4_K_XL; done
```

```
export LLM_API_KEY=sk-..real..or..placeholder..key...

for i in {0..9}; do echo -n "TEST: ${i} "; bash llm_benchmark_norsk_finn_adressen.sh http://127.0.0.1:8888/v1/chat/completions unsloth/gemma-4-26B-A4B-it-qat-GGUF:UD-Q4_K_XL; done
```
