# nelson.ai.isAssistantEnabled

Vrai lorsque l'interface de l'assistant IA est activee.

## 📝 Syntaxe

- tf = nelson.ai.isAssistantEnabled()

## 📄 Description


<b>nelson.ai.isAssistantEnabled</b> renvoie <b>true</b> lorsque l'interface de l'assistant IA est activee pour la session courante, et <b>false</b> sinon. 

Les panneaux de l'assistant (le dock de la console, les aides de l'editeur et du notebook, et le panneau de construction NFlow) sont masques par defaut. Ils apparaissent uniquement lorsque la variable d'environnement <b>NELSON\_ASSISTANT\_AI</b> vaut <b>1</b> avant le demarrage de Nelson. 

Les fonctions <b>nelson.ai.\*</b> restent appelables depuis la console et les scripts, que l'interface soit activee ou non. Les interfaces Qt, web et NFlow lisent la meme variable d'environnement, donc cette fonction est le reflet scriptable de ce controle.

## 💡 Exemple

Verifier si l'interface de l'assistant est activee.

```matlab

tf = nelson.ai.isAssistantEnabled()

```


## 🔗 Voir aussi

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.agent](../ai/nelson.ai.agent.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
