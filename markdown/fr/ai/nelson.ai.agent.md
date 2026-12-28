# nelson.ai.agent

Execute une boucle d'assistant agentique capable d'appeler des outils Nelson.

## 📝 Syntaxe

- answer = nelson.ai.agent(prompt)
- answer = nelson.ai.agent(prompt, options)
- [answer, transcript] = nelson.ai.agent(prompt, options)

## 📥 Argument d'entrée

- prompt - chaine de caracteres: la tache decrite en langage naturel.
- options - structure scalaire issue de nelson.ai.options; un champ optionnel MaxSteps limite le nombre d'etapes d'outil.

## 📤 Argument de sortie

- answer - chaine de caracteres: la reponse finale de l'assistant.
- transcript - chaine de caracteres: l'echange complet, avec les resultats d'outils.

## 📄 Description


<b>nelson.ai.agent</b> pilote une boucle agentique: le modele peut demander des outils Nelson, executes dans la session vivante avec <b>nelson.ai.mcp.call</b>, et les resultats lui sont renvoyes jusqu'a une reponse finale. 

Elle requiert un fournisseur d'IA joignable via <b>nelson.ai.options</b> et <b>nelson.ai.ask</b>, par exemple un serveur Ollama local ou un point d'acces compatible OpenAI. 

Le modele demande un outil en repondant par un objet JSON <b>{"tool": "<name>", "arguments": {...}}</b>, et termine en repondant par du texte simple.

## 💡 Exemple

Requiert un fournisseur configure (par exemple un serveur Ollama local).

```matlab
opts = nelson.ai.options();
answer = nelson.ai.agent('Compute the mean of 1:10 and show it.', opts);
disp(answer)

```


## 🔗 Voir aussi

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.options](../ai/nelson.ai.options.md), [nelson.ai.mcp.call](../ai/nelson.ai.mcp.call.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
