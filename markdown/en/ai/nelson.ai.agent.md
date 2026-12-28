# nelson.ai.agent

Run an agentic assistant loop that can call Nelson tools.

## 📝 Syntax

- answer = nelson.ai.agent(prompt)
- answer = nelson.ai.agent(prompt, options)
- [answer, transcript] = nelson.ai.agent(prompt, options)

## 📥 Input argument

- prompt - string scalar or character vector: the task described in plain language.
- options - scalar struct from nelson.ai.options; an optional MaxSteps field limits the number of tool steps.

## 📤 Output argument

- answer - character vector: the final assistant answer.
- transcript - character vector: the full exchange, including tool results.

## 📄 Description


<b>nelson.ai.agent</b> drives an agentic loop: the model may request Nelson tools, which are run in the live session with <b>nelson.ai.mcp.call</b>, and the results are fed back until a final answer is produced. 

It requires an AI provider reachable through <b>nelson.ai.options</b> and <b>nelson.ai.ask</b>, for example a local Ollama server or an OpenAI-compatible endpoint. 

The model requests a tool by replying with a JSON object <b>{"tool": "<name>", "arguments": {...}}</b>, and ends by replying with plain text.

## 💡 Example

Requires a configured provider (for example a local Ollama server).

```matlab
opts = nelson.ai.options();
answer = nelson.ai.agent('Compute the mean of 1:10 and show it.', opts);
disp(answer)

```


## 🔗 See also

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.options](../ai/nelson.ai.options.md), [nelson.ai.mcp.call](../ai/nelson.ai.mcp.call.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
