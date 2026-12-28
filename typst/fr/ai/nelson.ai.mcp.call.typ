#import "nelson_help.typ": *

= nelson.ai.mcp.call <ai:nelson.ai.mcp.call>

Appelle un outil de l'assistant Nelson dans la session courante.

== Syntaxe

- #raw("result = nelson.ai.mcp.call(name)");
- #raw("result = nelson.ai.mcp.call(name, args)");

== Argument d'entrée

/ name: chaine de caracteres: le nom de l'outil, par exemple 'evaluate\_nelson\_code'.
/ args: structure scalaire: les arguments de l'outil, dont les champs suivent le schema d'entree de l'outil.

== Argument de sortie

/ result: structure scalaire avec les champs success, output, error, image, data et duration.

== Description

#strong[nelson.ai.mcp.call]; execute l'un des outils de l'assistant Nelson directement dans l'interpreteur, sans le transport stdio utilise par #strong[nelson.ai.mcp.server];.

 C'est le pont in-process utilise par les boucles d'assistant comme #strong[nelson.ai.agent];.

 Les outils disponibles incluent evaluate\_nelson\_code, run\_nelson\_file, create\_nelson\_plot, get\_nelson\_workspace, get\_nelson\_help, find\_nelson\_symbol, lint\_nelson\_code et check\_nelson\_code. Voir #strong[nelson.ai.mcp.info]; pour la liste complete.


== Exemple

``````matlab
result = nelson.ai.mcp.call('evaluate_nelson_code', struct('code', 'disp(2 + 3)'));
disp(result.output)

``````


== Voir aussi

#nlink(<ai:nelson.ai.agent>)[nelson.ai.agent];, #nlink(<ai:nelson.ai.mcp.info>)[nelson.ai.mcp.info];, #nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
