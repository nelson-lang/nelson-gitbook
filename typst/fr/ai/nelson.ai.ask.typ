#import "nelson_help.typ": *

= nelson.ai.ask <ai:nelson.ai.ask>

Interroge un fournisseur IA externe depuis Nelson.

== Syntaxe

- #raw("text = nelson.ai.ask(prompt)");
- #raw("[text, response] = nelson.ai.ask(prompt, options)");

== Description

#strong[nelson.ai.ask]; appelle un fournisseur IA configure tel qu'Ollama ou un endpoint HTTP compatible OpenAI.

 Pour Ollama, #strong[nelson.ai.ask]; utilisé par défaut l'endpoint HTTP local #strong[http:\/\/127.0.0.1:11434\/api\/generate]; et envoie des requêtes sans streaming.

 Cette fonction interroge le fournisseur directement depuis Nelson. Elle n'expose pas les outils MCP. Utiliser #strong[nelson.ai.mcp.server]; lorsqu'un agent externe doit appeler les outils Nelson.


== Exemples

Interroger un modèle Ollama local avec l'endpoint par défaut.

``````matlab

% Dans un terminal, demarrer Ollama et telecharger un modele:
%   ollama serve
%   ollama pull llama3.2

opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', 'llama3.2', ...
                 'Endpoint', 'http://127.0.0.1:11434/api/generate', ...
                 'Timeout', 120, ...
                 'SystemPrompt', 'Retourne uniquement du code Nelson. Les fonctions Nelson utilisent la syntaxe: function y = name(x), instructions, end.', ...
                 'Think', false, ...
                 'NumPredict', 200, ...
                 'Temperature', 0);

answer = nelson.ai.ask('Ecris une fonction y = vector_mean(x). Utilise y = mean(x).', opts)

``````

Retourner le texte génère et la réponse Ollama brute.

``````matlab

opts = nelson.ai.options('Provider', 'ollama', 'Model', 'llama3.2');
[text, response] = nelson.ai.ask('Explique la difference entre plot et semilogy dans Nelson.', opts);
disp(text)
disp(response.total_duration)

``````

Utiliser le premier modèle Ollama local avec une réponse limitée.

``````matlab

models = nelson.ai.models();
opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', models{1}, ...
                 'SystemPrompt', 'Retourne uniquement du code Nelson. Les fonctions Nelson utilisent la syntaxe: function y = name(x), instructions, end.', ...
                 'Think', false, ...
                 'NumPredict', 120, ...
                 'Temperature', 0);
answer = nelson.ai.ask('Ecris une fonction y = vector_mean(x). Utilise y = mean(x).', opts)

``````


== Voir aussi

#nlink(<ai:nelson.ai.models>)[nelson.ai.models];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];, #nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
