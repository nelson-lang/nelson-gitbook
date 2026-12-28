#import "nelson_help.typ": *

= nelson.ai.models <ai:nelson.ai.models>

Liste les modèles disponibles chez un fournisseur IA.

== Syntaxe

- #raw("models = nelson.ai.models()");
- #raw("models = nelson.ai.models(options)");
- #raw("[models, response] = nelson.ai.models(options)");

== Description

#strong[nelson.ai.models]; retourne les noms des modèles disponibles pour un fournisseur IA configure.

 Pour Ollama, #strong[nelson.ai.models]; appelle l'endpoint local #strong[\/api\/tags]; déduit de l'endpoint stocke dans #strong[options];. L'endpoint par défaut est #strong[http:\/\/127.0.0.1:11434\/api\/tags];.

 Pour les fournisseurs compatibles OpenAI, #strong[nelson.ai.models]; appelle #strong[\/v1\/models]; déduit de l'endpoint configure et utilise #strong[TokenEnvVar]; comme bearer token lorsqu'il est fourni.

 La première sortie est un tableau de cellules contenant les noms de modèles. La seconde sortie optionnelle contient la réponse brute du fournisseur.


== Exemples

Lister les modèles Ollama locaux.

``````matlab

models = nelson.ai.models()

``````

Utiliser le premier modèle Ollama disponible avec nelson.ai.ask.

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

Utiliser un modèle Ollama local connu.

``````matlab

opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', 'gemma4:latest', ...
                 'SystemPrompt', 'Retourne uniquement du code Nelson. Les fonctions Nelson utilisent la syntaxe: function y = name(x), instructions, end.', ...
                 'Think', false, ...
                 'NumPredict', 120, ...
                 'Temperature', 0);
answer = nelson.ai.ask('Ecris une fonction y = vector_mean(x). Utilise y = mean(x).', opts)

``````

Lister les modèles d'un endpoint local compatible OpenAI.

``````matlab

opts = nelson.ai.options('Provider', 'openai-compatible', ...
                 'Endpoint', 'http://127.0.0.1:8000/v1/chat/completions', ...
                 'Timeout', 30);
models = nelson.ai.models(opts)

``````

Lister les modèles d'un endpoint compatible OpenAI avec token.

``````matlab

% Definir MY_AI_TOKEN dans l'environnement avant de demarrer Nelson.
opts = nelson.ai.options('Provider', 'openai-compatible', ...
                 'Endpoint', 'https://example.local/v1/chat/completions', ...
                 'TokenEnvVar', 'MY_AI_TOKEN', ...
                 'Timeout', 30);
models = nelson.ai.models(opts)

``````


== Voir aussi

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
