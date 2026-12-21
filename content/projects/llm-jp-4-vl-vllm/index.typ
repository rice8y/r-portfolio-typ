#import "/content/_prelude.typ": *

#show: project.with(
  title: "llm-jp-4-vl-vllm",
  description: "An unofficial vLLM plugin for LLM-jp-4-VL 9B and 9B beta.",
  date: "2026-11-21",
  start_date: "2026-11-21",
  section: "projects",
  toc: false,
  languages: ("Python",),
  links: (
    (label: "GitHub", url: "https://github.com/rice8y/llm-jp-4-vl-vllm"),
  ),
)

*Unofficial* #link("https://docs.vllm.ai/")[vLLM] plugin for #link("https://huggingface.co/llm-jp/llm-jp-4-vl-9b")[LLM-jp-4-VL 9B] and #link("https://huggingface.co/llm-jp/llm-jp-4-vl-9b-beta")[9B beta].

== Installation

```bash
pip install git+https://github.com/rice8y/llm-jp-4-vl-vllm.git
```

Add `--no-deps` if a #link("https://github.com/rice8y/llm-jp-4-vl-vllm/blob/main/pyproject.toml")[compatible vLLM version] is already installed.

== Offline inference

```python
from PIL import Image
from transformers import AutoProcessor
from vllm import LLM, SamplingParams

model = "llm-jp/llm-jp-4-vl-9b"
processor = AutoProcessor.from_pretrained(model, trust_remote_code=True)
llm = LLM(model, trust_remote_code=True)

image = Image.open("example.jpg")
messages = [
    {
        "role": "user",
        "content": [
            {"type": "image", "image": image},
            {"type": "text", "text": "この画像には何が写っていますか？"},
        ],
    }
]
prompt = processor.apply_chat_template(
    messages,
    tokenize=False,
    add_generation_prompt=True,
    reasoning_effort="low",
)
result = llm.generate(
    {"prompt": prompt, "multi_modal_data": {"image": image}},
    SamplingParams(temperature=0, max_tokens=4096, skip_special_tokens=False),
)[0]
print(result.outputs[0].text)
```

If GPU memory is limited, try `max_model_len=8192` in `LLM(...)`.
`"low"` does not reliably disable reasoning for images. See the #link("https://huggingface.co/llm-jp/llm-jp-4-vl-9b#usage")[model card] and the #link("https://github.com/llm-jp/llm-jp-4-vl/blob/main/cookbooks/basic.py")[official cookbook] for final-answer extraction.

== License

This project is distributed under the #link("https://github.com/rice8y/llm-jp-4-vl-vllm/blob/main/LICENSE")[Apache License 2.0].

The plugin is based on the #link("https://github.com/llm-jp/llm-jp-4-vl")[LLM-jp-4-VL reference implementation].
