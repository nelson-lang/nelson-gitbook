#import "../nelson_help.typ": *

= stringLength <nflow_blocks:string.stringLength>


#block-icon(image("stringLength.svg"))

Produit la longueur d un signal chaîne.

== Syntaxe

- #raw("Block type: stringLength");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Produit la longueur d un signal chaîne.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs chaîne], 
  [Type], [#raw("stringLength");], 
  [Libellé], [String Length], 
)
  #strong[Description];

 Produit le nombre de caractères de la chaîne d entrée sous forme de signal int32. La longueur compte les octets du texte UTF-8.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal chaîne.], [left], [x\=0, y\=30], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Longueur int32.], [right], [x\=100, y\=30], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [stringLength], 
  [Famille], [Blocs chaîne], 
  [Taille graphique], [100 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [aucun], 
  [Type de données signaux], [entrée chaîne, sortie int32], 
)
 #strong[Algorithmes];

 

- Bloc algébrique à traversée directe. #strong[Équation ou règle];

 #latex("y = \\operatorname{length}(u)"); #strong[Capacités et limites];

 Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:string.stringConstant>)[stringConstant];, #nlink(<nflow_blocks:string.stringCompare>)[stringCompare];, #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
