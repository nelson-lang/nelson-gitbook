#import "../nelson_help.typ": *

= stringConcatenate <nflow_blocks:string.stringConcatenate>


#block-icon(image("stringConcatenate.svg"))

Concatène des signaux chaîne.

== Syntaxe

- #raw("Block type: stringConcatenate");

== Argument d'entrée

/ input ports: 2 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Concatène des signaux chaîne.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs chaîne], 
  [Type], [#raw("stringConcatenate");], 
  [Libellé], [String Concatenate], 
)
  #strong[Description];

 Produit la concaténation de ses chaînes d entrée, dans l ordre des ports. Le paramètre Inputs fixe le nombre de ports d entrée.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Premier signal chaîne.], [left], [x\=0, y\=27], 
  [Port\_2], [Second signal chaîne.], [left], [x\=0, y\=53], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal chaîne concaténé.], [right], [x\=100, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("Inputs");], [2], [Nombre de ports d entrée (défaut 2).], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Inputs"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [stringConcatenate], 
  [Famille], [Blocs chaîne], 
  [Taille graphique], [100 x 80], 
  [Phases], [INIT, ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [aucun], 
  [Type de données signaux], [chaîne], 
)
 #strong[Algorithmes];

 

- Bloc algébrique à traversée directe.
- Une entrée non connectée apporte la chaîne vide. #strong[Équation ou règle];

 #latex("y = u_1 \\Vert u_2 \\Vert \\dots \\Vert u_n"); #strong[Capacités et limites];

 Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:string.stringConstant>)[stringConstant];, #nlink(<nflow_blocks:string.stringCompare>)[stringCompare];, #nlink(<nflow_blocks:string.stringLength>)[stringLength];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
