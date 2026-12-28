#import "nelson_help.typ": *

= nelson.ai.models <ai:nelson.ai.models>

List models available from an AI provider.

== Syntax

- #raw("models = nelson.ai.models()");
- #raw("models = nelson.ai.models(options)");
- #raw("[models, response] = nelson.ai.models(options)");

== Description

#strong[nelson.ai.models]; returns the available model names for a configured AI provider.

 For Ollama, #strong[nelson.ai.models]; calls the local #strong[\/api\/tags]; endpoint derived from the endpoint stored in #strong[options];. The default endpoint is #strong[http:\/\/127.0.0.1:11434\/api\/tags];.

 For OpenAI-compatible providers, #strong[nelson.ai.models]; calls #strong[\/v1\/models]; derived from the configured endpoint and uses #strong[TokenEnvVar]; as a bearer token when provided.

 The first output is a cell array of model names. The optional second output is the raw provider response.


== Examples

List local Ollama models.

``````matlab

models = nelson.ai.models()

``````

Use the first available Ollama model with nelson.ai.ask.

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

Use a known local Ollama model.

``````matlab

opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', 'gemma4:latest', ...
                 'SystemPrompt', 'Return only Nelson code. Nelson functions use syntax: function y = name(x), statements, end.', ...
                 'Think', false, ...
                 'NumPredict', 120, ...
                 'Temperature', 0);
answer = nelson.ai.ask('Write function y = vector_mean(x). Use y = mean(x).', opts)

``````

List models from an OpenAI-compatible local endpoint.

``````matlab

opts = nelson.ai.options('Provider', 'openai-compatible', ...
                 'Endpoint', 'http://127.0.0.1:8000/v1/chat/completions', ...
                 'Timeout', 30);
models = nelson.ai.models(opts)

``````

List models from an OpenAI-compatible endpoint requiring a token.

``````matlab

% Define MY_AI_TOKEN in the environment before starting Nelson.
opts = nelson.ai.options('Provider', 'openai-compatible', ...
                 'Endpoint', 'https://example.local/v1/chat/completions', ...
                 'TokenEnvVar', 'MY_AI_TOKEN', ...
                 'Timeout', 30);
models = nelson.ai.models(opts)

``````


== See also

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)
