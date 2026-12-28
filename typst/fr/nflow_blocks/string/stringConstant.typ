#import "../nelson_help.typ": *

= stringConstant <nflow_blocks:string.stringConstant>


#block-icon(image("stringConstant.svg"))

Produit un signal chaîne constant.

== Syntaxe

- #raw("Block type: stringConstant");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Produit un signal chaîne constant.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs chaîne], 
  [Type], [#raw("stringConstant");], 
  [Libellé], [String Constant], 
)
  #strong[Description];

 Produit le texte du paramètre String sous forme de signal chaîne. Une valeur écrite entre guillemets doubles ou simples désigne son contenu.

 #strong[Ports];

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal chaîne contenant le paramètre String.], [right], [x\=100, y\=30], 
)
 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("String");], [Hello], [Texte du signal de sortie.], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("String"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [stringConstant], 
  [Famille], [Blocs chaîne], 
  [Taille graphique], [100 x 60], 
  [Phases], [OUTPUT], 
  [Traversée directe], [non], 
  [État ou historique interne], [aucun], 
  [Type de données signaux], [chaîne], 
)
 #strong[Algorithmes];

 

- Bloc source : la sortie est écrite pendant la phase OUTPUT.
- La chaîne vide est une valeur valide. #strong[Équation ou règle];

 #latex("y = \\text{String}"); #strong[Capacités et limites];

 Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:string.stringCompare>)[stringCompare];, #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate];, #nlink(<nflow_blocks:string.stringLength>)[stringLength];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
