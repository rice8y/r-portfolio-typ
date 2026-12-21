#import "/content/_prelude.typ": *

#show: project.with(
  title: "sarashina-vision-vllm",
  description: "An unofficial vLLM plugin for Sarashina2-Vision and Sarashina2.2-Vision.",
  date: "2026-11-21",
  start_date: "2026-11-21",
  section: "projects",
  toc: false,
  languages: ("Python",),
  links: (
    (label: "GitHub", url: "https://github.com/rice8y/sarashina-vision-vllm"),
  ),
)

*Unofficial* #link("https://docs.vllm.ai/")[vLLM] plugin for #link("https://huggingface.co/sbintuitions/sarashina2-vision-8b")[Sarashina2-Vision 8B], #link("https://huggingface.co/sbintuitions/sarashina2-vision-14b")[14B], and #link("https://huggingface.co/sbintuitions/sarashina2.2-vision-3b")[Sarashina2.2-Vision 3B].

== Installation

```bash
pip install git+https://github.com/rice8y/sarashina-vision-vllm.git
```

Add `--no-deps` if a #link("https://github.com/rice8y/sarashina-vision-vllm/blob/main/pyproject.toml")[compatible vLLM version] is already installed.

== Offline inference

```python
from PIL import Image
from vllm import LLM, SamplingParams

from sarashina_vision_vllm.chat import get_chat_template

model = "sbintuitions/sarashina2-vision-8b"
llm = LLM(model, tokenizer_mode="sarashina")
tokenizer = llm.get_tokenizer()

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
prompt = tokenizer.apply_chat_template(
    messages,
    chat_template=get_chat_template(tokenizer),
    tokenize=False,
    add_generation_prompt=True,
)
result = llm.generate(
    {"prompt": prompt, "multi_modal_data": {"image": image}},
    SamplingParams(temperature=0, max_tokens=256, stop=["\n###"]),
)[0]
print(result.outputs[0].text)
```

`tokenizer_mode="sarashina"` loads the checkpoint's Unigram tokenizer directly.
The default Llama tokenizer loader in Transformers v5 can load it as BPE and produce different token IDs.

Keep `trust_remote_code` disabled. For Sarashina2.2-Vision 3B, omit `stop`.
For text-only input, omit the image part and `multi_modal_data`.

== License

This project is distributed under the #link("https://github.com/rice8y/sarashina-vision-vllm/blob/main/LICENSE")[Apache License 2.0].

The plugin is based on the #link("https://huggingface.co/sbintuitions/sarashina2-vision-8b/blob/main/modeling_sarashina2_vision.py")[SB Intuitions reference implementation].
