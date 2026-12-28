#import "nelson_help.typ": *

= nelson.ai.options <ai:nelson.ai.options>

Crée les options pour les requêtes a un fournisseur IA.

== Syntaxe

- #raw("options = nelson.ai.options()");
- #raw("options = nelson.ai.options(name, value, ...)");

== Description

#strong[nelson.ai.options]; crée une structure scalaire utilisée par #strong[nelson.ai.ask];.

 Le fournisseur par défaut est #strong[ollama];, le modèle par défaut est #strong[llama3];, et l'endpoint par défaut est #strong[http:\/\/127.0.0.1:11434\/api\/generate];.

 Les options supportées sont #strong[Provider];, #strong[Model];, #strong[Endpoint];, #strong[TokenEnvVar];, #strong[Timeout];, #strong[SystemPrompt];, #strong[Think];, #strong[NumPredict]; et #strong[Temperature];.

 Pour Ollama, #strong[Think];, #strong[NumPredict]; et #strong[Temperature]; sont envoyés dans la requête. Utilisez-les pour limiter les réponses des modèles locaux.


== Exemple

Créer des options Ollama pour un modèle local.

``````matlab

opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', 'llama3.2', ...
                 'Endpoint', 'http://127.0.0.1:11434/api/generate', ...
                 'Timeout', 180, ...
                 'Think', false, ...
                 'NumPredict', 200, ...
                 'Temperature', 0);

``````


== Voir aussi

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.models>)[nelson.ai.models];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
