#import "nelson_help.typ": *

= nelson.ai.ask <ai:nelson.ai.ask>

Ask an external AI provider from Nelson.

== Syntax

- #raw("text = nelson.ai.ask(prompt)");
- #raw("[text, response] = nelson.ai.ask(prompt, options)");

== Description

#strong[nelson.ai.ask]; calls a configured AI provider such as Ollama or an OpenAI-compatible HTTP endpoint.

 For Ollama, #strong[nelson.ai.ask]; uses the local HTTP API endpoint #strong[http:\/\/127.0.0.1:11434\/api\/generate]; by default and sends non-streaming requests.

 This function asks the provider directly from Nelson. It does not expose MCP tools. Use #strong[nelson.ai.mcp.server]; when an external agent must call Nelson tools.


== Examples

Ask a local Ollama model with the default endpoint.

``````matlab

% In a terminal, start Ollama and pull a model first:
%   ollama serve
%   ollama pull llama3.2

opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', 'llama3.2', ...
                 'Endpoint', 'http://127.0.0.1:11434/api/generate', ...
                 'Timeout', 120, ...
                 'SystemPrompt', 'Return only Nelson code. Nelson functions use syntax: function y = name(x), statements, end.', ...
                 'Think', false, ...
                 'NumPredict', 200, ...
                 'Temperature', 0);

answer = nelson.ai.ask('Write function y = vector_mean(x). Use y = mean(x).', opts)

``````

Return both the generated text and the raw Ollama response.

``````matlab

opts = nelson.ai.options('Provider', 'ollama', 'Model', 'llama3.2');
[text, response] = nelson.ai.ask('Explain the difference between plot and semilogy in Nelson.', opts);
disp(text)
disp(response.total_duration)

``````

Use the first local Ollama model with a bounded response.

``````matlab

models = nelson.ai.models();
opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', models{1}, ...
                 'SystemPrompt', 'Return only Nelson code. Nelson functions use syntax: function y = name(x), statements, end.', ...
                 'Think', false, ...
                 'NumPredict', 120, ...
                 'Temperature', 0);
answer = nelson.ai.ask('Write function y = vector_mean(x). Use y = mean(x).', opts)

``````


== See also

#nlink(<ai:nelson.ai.models>)[nelson.ai.models];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];, #nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)
