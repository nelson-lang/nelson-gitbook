# nelson.ai.models

Liste les modèles disponibles chez un fournisseur IA.

## 📝 Syntaxe

- models = nelson.ai.models()
- models = nelson.ai.models(options)
- [models, response] = nelson.ai.models(options)

## 📄 Description


<b>nelson.ai.models</b> retourne les noms des modèles disponibles pour un fournisseur IA configure. 

Pour Ollama, <b>nelson.ai.models</b> appelle l'endpoint local <b>/api/tags</b> déduit de l'endpoint stocke dans <b>options</b>. L'endpoint par défaut est <b>http://127.0.0.1:11434/api/tags</b>. 

Pour les fournisseurs compatibles OpenAI, <b>nelson.ai.models</b> appelle <b>/v1/models</b> déduit de l'endpoint configure et utilise <b>TokenEnvVar</b> comme bearer token lorsqu'il est fourni. 

La première sortie est un tableau de cellules contenant les noms de modèles. La seconde sortie optionnelle contient la réponse brute du fournisseur.

## 💡 Exemples

Lister les modèles Ollama locaux.

```matlab

models = nelson.ai.models()

```
Utiliser le premier modèle Ollama disponible avec nelson.ai.ask.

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
Utiliser un modèle Ollama local connu.

```matlab

opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', 'gemma4:latest', ...
                 'SystemPrompt', 'Retourne uniquement du code Nelson. Les fonctions Nelson utilisent la syntaxe: function y = name(x), instructions, end.', ...
                 'Think', false, ...
                 'NumPredict', 120, ...
                 'Temperature', 0);
answer = nelson.ai.ask('Ecris une fonction y = vector_mean(x). Utilise y = mean(x).', opts)

```
Lister les modèles d'un endpoint local compatible OpenAI.

```matlab

opts = nelson.ai.options('Provider', 'openai-compatible', ...
                 'Endpoint', 'http://127.0.0.1:8000/v1/chat/completions', ...
                 'Timeout', 30);
models = nelson.ai.models(opts)

```
Lister les modèles d'un endpoint compatible OpenAI avec token.

```matlab

% Definir MY_AI_TOKEN dans l'environnement avant de demarrer Nelson.
opts = nelson.ai.options('Provider', 'openai-compatible', ...
                 'Endpoint', 'https://example.local/v1/chat/completions', ...
                 'TokenEnvVar', 'MY_AI_TOKEN', ...
                 'Timeout', 30);
models = nelson.ai.models(opts)

```


## 🔗 Voir aussi

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.options](../ai/nelson.ai.options.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
