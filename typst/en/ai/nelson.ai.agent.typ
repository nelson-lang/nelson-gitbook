#import "nelson_help.typ": *

= nelson.ai.agent <ai:nelson.ai.agent>

Run an agentic assistant loop that can call Nelson tools.

== Syntax

- #raw("answer = nelson.ai.agent(prompt)");
- #raw("answer = nelson.ai.agent(prompt, options)");
- #raw("[answer, transcript] = nelson.ai.agent(prompt, options)");

== Input argument

/ prompt: string scalar or character vector: the task described in plain language.
/ options: scalar struct from nelson.ai.options; an optional MaxSteps field limits the number of tool steps.

== Output argument

/ answer: character vector: the final assistant answer.
/ transcript: character vector: the full exchange, including tool results.

== Description

#strong[nelson.ai.agent]; drives an agentic loop: the model may request Nelson tools, which are run in the live session with #strong[nelson.ai.mcp.call];, and the results are fed back until a final answer is produced.

 It requires an AI provider reachable through #strong[nelson.ai.options]; and #strong[nelson.ai.ask];, for example a local Ollama server or an OpenAI-compatible endpoint.

 The model requests a tool by replying with a JSON object #strong[{"tool": "\<name\>", "arguments": {...}}];, and ends by replying with plain text.


== Example

Requires a configured provider (for example a local Ollama server).

``````matlab
opts = nelson.ai.options();
answer = nelson.ai.agent('Compute the mean of 1:10 and show it.', opts);
disp(answer)

``````


== See also

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];, #nlink(<ai:nelson.ai.mcp.call>)[nelson.ai.mcp.call];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
