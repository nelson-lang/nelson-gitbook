#import "nelson_help.typ": *

= nelson.ai.isAssistantEnabled <ai:nelson.ai.isAssistantEnabled>

Vrai lorsque l'interface de l'assistant IA est activee.

== Syntaxe

- #raw("tf = nelson.ai.isAssistantEnabled()");

== Description

#strong[nelson.ai.isAssistantEnabled]; renvoie #strong[true]; lorsque l'interface de l'assistant IA est activee pour la session courante, et #strong[false]; sinon.

 Les panneaux de l'assistant (le dock de la console, les aides de l'editeur et du notebook, et le panneau de construction NFlow) sont masques par defaut. Ils apparaissent uniquement lorsque la variable d'environnement #strong[NELSON\_ASSISTANT\_AI]; vaut #strong[1]; avant le demarrage de Nelson.

 Les fonctions #strong[nelson.ai.\*]; restent appelables depuis la console et les scripts, que l'interface soit activee ou non. Les interfaces Qt, web et NFlow lisent la meme variable d'environnement, donc cette fonction est le reflet scriptable de ce controle.


== Exemple

Verifier si l'interface de l'assistant est activee.

``````matlab

tf = nelson.ai.isAssistantEnabled()

``````


== Voir aussi

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
