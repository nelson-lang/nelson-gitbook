#import "nelson_help.typ": *

= nelson.ai.agent <ai:nelson.ai.agent>

Execute une boucle d'assistant agentique capable d'appeler des outils Nelson.

== Syntaxe

- #raw("answer = nelson.ai.agent(prompt)");
- #raw("answer = nelson.ai.agent(prompt, options)");
- #raw("[answer, transcript] = nelson.ai.agent(prompt, options)");

== Argument d'entrée

/ prompt: chaine de caracteres: la tache decrite en langage naturel.
/ options: structure scalaire issue de nelson.ai.options; un champ optionnel MaxSteps limite le nombre d'etapes d'outil.

== Argument de sortie

/ answer: chaine de caracteres: la reponse finale de l'assistant.
/ transcript: chaine de caracteres: l'echange complet, avec les resultats d'outils.

== Description

#strong[nelson.ai.agent]; pilote une boucle agentique: le modele peut demander des outils Nelson, executes dans la session vivante avec #strong[nelson.ai.mcp.call];, et les resultats lui sont renvoyes jusqu'a une reponse finale.

 Elle requiert un fournisseur d'IA joignable via #strong[nelson.ai.options]; et #strong[nelson.ai.ask];, par exemple un serveur Ollama local ou un point d'acces compatible OpenAI.

 Le modele demande un outil en repondant par un objet JSON #strong[{"tool": "\<name\>", "arguments": {...}}];, et termine en repondant par du texte simple.


== Exemple

Requiert un fournisseur configure (par exemple un serveur Ollama local).

``````matlab
opts = nelson.ai.options();
answer = nelson.ai.agent('Compute the mean of 1:10 and show it.', opts);
disp(answer)

``````


== Voir aussi

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];, #nlink(<ai:nelson.ai.mcp.call>)[nelson.ai.mcp.call];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
