#import "nelson_help.typ": *

= dlgenerategateway <dynamic_link:dlgenerategateway>

Génère une gateway C++

== Syntaxe

- #raw("dlgenerategateway(destinationdir, module_name, builtin_table)");

== Argument d'entrée

/ destinationdir: a string: destination directory where is generated the gateway file.
/ module\_name: a string: module name exposed in Nelson.
/ builtin\_table: une cellule de cellules {nom exposé dans Nelson, nombre d'arguments de sortie, nombre d'arguments d'entrée, type de fonction native (optionnel), mode de surcharge (optionnel)}

== Description

#strong[dlgenerategateway]; génère une gateway C++ utilisée par#strong[addmodule];.

 Le type de fonction native indique comment la fonction C++ est appelée et ce qu'elle fait de l'espace de travail de son appelant :

 

- #strong['CPP\_BUILTIN']; (par défaut) : la fonction reçoit uniquement ses entrées.
- #strong['CPP\_BUILTIN\_WITH\_EVALUATOR']; : la fonction reçoit aussi l'évaluateur ; les variables de l'appelant lui sont rendues visibles avant chaque appel.
- #strong['CPP\_BUILTIN\_WITH\_EVALUATOR\_NO\_CALLER\_WORKSPACE']; : la fonction reçoit l'évaluateur mais ne lit ni ne modifie jamais les variables de son appelant (pas d'eval, pas de recherche de variable, pas de nargin ni d'inputname, pas de callback utilisateur), les appels sont donc plus rapides.
- #strong['CPP\_BUILTIN\_WITH\_EVALUATOR\_CALLER\_WORKSPACE\_ACCESS']; : la fonction reçoit l'évaluateur et lit ou modifie les variables de son appelant, comme eval, clear ou load ; elles lui sont rendues visibles avant l'appel et relues après. Le mode de surcharge est #strong['NLS\_OVERLOAD\_AUTO\_ON']; (par défaut) ou #strong['NLS\_OVERLOAD\_AUTO\_OFF'];.


== Exemple

Génère la passerelle d'un module nommé my\_module avec deux fonctions natives

``````matlab
dlgenerategateway(tempdir(), 'my_module', {{'cpp_sum', 1, 2}; {'cpp_sub', 2, 3}});
text = fileread([tempdir(), 'Gateway.cpp'])
``````


== Voir aussi

#nlink(<modules_manager:addmodule>)[addmodule];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [types de fonctions natives 'CPP\_BUILTIN\_WITH\_EVALUATOR\_NO\_CALLER\_WORKSPACE' et 'CPP\_BUILTIN\_WITH\_EVALUATOR\_CALLER\_WORKSPACE\_ACCESS'.],
)

// Auteur: Allan CORNET
