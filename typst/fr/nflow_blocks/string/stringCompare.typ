#import "../nelson_help.typ": *

= stringCompare <nflow_blocks:string.stringCompare>


#block-icon(image("stringCompare.svg"))

Compare deux signaux chaîne.

== Syntaxe

- #raw("Block type: stringCompare");

== Argument d'entrée

/ input ports: 2 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Compare deux signaux chaîne.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs chaîne], 
  [Type], [#raw("stringCompare");], 
  [Libellé], [String Compare], 
)
  #strong[Description];

 Produit vrai (1) quand les deux chaînes d entrée sont égales, sinon faux (0). CaseSensitive à false ignore la casse ; NumCharacters supérieur à 0 ne compare que les NumCharacters premiers caractères.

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
  [Port\_1], [Résultat booléen de la comparaison.], [right], [x\=100, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("CaseSensitive");], [true], [Quand vrai (défaut), la casse compte.], 
  [#raw("NumCharacters");], [0], [0 compare les chaînes entières ; N supérieur à 0 compare les N premiers caractères.], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("CaseSensitive");
- #raw("NumCharacters"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [stringCompare], 
  [Famille], [Blocs chaîne], 
  [Taille graphique], [100 x 80], 
  [Phases], [INIT, ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [aucun], 
  [Type de données signaux], [entrées chaîne, sortie booléenne], 
)
 #strong[Algorithmes];

 

- Bloc algébrique à traversée directe.
- Une entrée connectée qui n est pas un signal chaîne arrête la simulation avec un diagnostic. #strong[Équation ou règle];

 #latex("y = (u_1 = u_2)"); #strong[Capacités et limites];

 Les signaux chaîne transportent du texte entre les blocs. Ils sont acceptés par les blocs chaîne, le bloc FMU (variables String et Binary), les ports d étiquettes et de sous-systèmes, display, ToWorkspace (un tableau de chaînes) et terminator ; tout autre bloc les rejette à la compilation.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/string/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/string/stringBlocks.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:string.stringConstant>)[stringConstant];, #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate];, #nlink(<nflow_blocks:string.stringLength>)[stringLength];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
