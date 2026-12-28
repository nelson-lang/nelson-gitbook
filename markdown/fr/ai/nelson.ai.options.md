# nelson.ai.options

Crée les options pour les requêtes a un fournisseur IA.

## 📝 Syntaxe

- options = nelson.ai.options()
- options = nelson.ai.options(name, value, ...)

## 📄 Description


<b>nelson.ai.options</b> crée une structure scalaire utilisée par <b>nelson.ai.ask</b>. 

Le fournisseur par défaut est <b>ollama</b>, le modèle par défaut est <b>llama3</b>, et l'endpoint par défaut est <b>http://127.0.0.1:11434/api/generate</b>. 

Les options supportées sont <b>Provider</b>, <b>Model</b>, <b>Endpoint</b>, <b>TokenEnvVar</b>, <b>Timeout</b>, <b>SystemPrompt</b>, <b>Think</b>, <b>NumPredict</b> et <b>Temperature</b>. 

Pour Ollama, <b>Think</b>, <b>NumPredict</b> et <b>Temperature</b> sont envoyés dans la requête. Utilisez-les pour limiter les réponses des modèles locaux.

## 💡 Exemple

Créer des options Ollama pour un modèle local.

```matlab

opts = nelson.ai.options('Provider', 'ollama', ...
                 'Model', 'llama3.2', ...
                 'Endpoint', 'http://127.0.0.1:11434/api/generate', ...
                 'Timeout', 180, ...
                 'Think', false, ...
                 'NumPredict', 200, ...
                 'Temperature', 0);

```


## 🔗 Voir aussi

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.models](../ai/nelson.ai.models.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
