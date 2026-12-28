#import "../nelson_help.typ": *

= stringToDouble <nflow_blocks:string.stringToDouble>


#block-icon(image("stringToDouble.svg"))

Convertit un signal chaîne en double.

== Syntaxe

- #raw("Block type: stringToDouble");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Convertit un signal chaîne en double.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs chaîne], 
  [Type], [#raw("stringToDouble");], 
  [Libellé], [String to Double], 
)
  #strong[Description];

 Interprète le texte d entrée comme un nombre décimal et le produit sous forme de double. Les espaces de début et de fin sont ignorés ; Inf, -Inf et NaN sont reconnus. Un texte qui n est pas un nombre donne NaN.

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
  [Port\_1], [Valeur double.], [right], [x\=100, y\=30], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [stringToDouble], 
  [Famille], [Blocs chaîne], 
  [Taille graphique], [100 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [aucun], 
  [Type de données signaux], [entrée chaîne, sortie double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique à traversée directe. #strong[Équation ou règle];

 #latex("y = \\operatorname{str2double}(u)"); #strong[Capacités et limites];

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
