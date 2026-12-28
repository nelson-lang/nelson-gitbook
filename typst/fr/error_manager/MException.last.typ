#import "nelson_help.typ": *

= MException.last <error_manager:MException.last>

Renvoie ou efface la dernière MException non interceptée.

== Syntaxe

- #raw("exception = MException.last");
- #raw("MException.last('reset')");

== Argument de sortie

/ exception: un objet MException.

== Description

#strong[MException.last]; renvoie la dernière exception non interceptée enregistrée par l'évaluateur. Les exceptions traitées par un bloc catch ne la modifient pas.

 #strong[MException.last('reset')]; efface l'exception enregistrée.


== Exemple

``````matlab
MException.last('reset');
exception = MException.last
``````


== Voir aussi

#nlink(<error_manager:MException>)[MException];, #nlink(<error_manager:lasterror>)[lasterror];, #nlink(<error_manager:getLastReport>)[getLastReport];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
