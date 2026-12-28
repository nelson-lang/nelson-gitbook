# nelson.ai.ask

Interroge un fournisseur IA externe depuis Nelson.

## 📝 Syntaxe

- text = nelson.ai.ask(prompt)
- [text, response] = nelson.ai.ask(prompt, options)

## 📄 Description


<b>nelson.ai.ask</b> appelle un fournisseur IA configure tel qu'Ollama ou un endpoint HTTP compatible OpenAI. 

Pour Ollama, <b>nelson.ai.ask</b> utilisé par défaut l'endpoint HTTP local <b>http://127.0.0.1:11434/api/generate</b> et envoie des requêtes sans streaming. 

Cette fonction interroge le fournisseur directement depuis Nelson. Elle n'expose pas les outils MCP. Utiliser <b>nelson.ai.mcp.server</b> lorsqu'un agent externe doit appeler les outils Nelson.

## 💡 Exemples

Interroger un modèle Ollama local avec l'endpoint par défaut.

```matlab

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

```
Retourner le texte génère et la réponse Ollama brute.

```matlab

opts = nelson.ai.options('Provider', 'ollama', 'Model', 'llama3.2');
[text, response] = nelson.ai.ask('Explique la difference entre plot et semilogy dans Nelson.', opts);
disp(text)
disp(response.total_duration)

```
Utiliser le premier modèle Ollama local avec une réponse limitée.

```matlab

models = nelson.ai.models();
opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', models{1}, ...
                 'SystemPrompt', 'Retourne uniquement du code Nelson. Les fonctions Nelson utilisent la syntaxe: function y = name(x), instructions, end.', ...
                 'Think', false, ...
                 'NumPredict', 120, ...
                 'Temperature', 0);
answer = nelson.ai.ask('Ecris une fonction y = vector_mean(x). Utilise y = mean(x).', opts)

```


## 🔗 Voir aussi

[nelson.ai.models](../ai/nelson.ai.models.md), [nelson.ai.options](../ai/nelson.ai.options.md), [nelson.ai.mcp.server](../ai/nelson.ai.mcp.server.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
