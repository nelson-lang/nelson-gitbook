#import "../nelson_help.typ": *

= toString <nflow_blocks:string.toString>


#block-icon(image("toString.svg"))

Convertit un nombre en signal chaîne.

== Syntaxe

- #raw("Block type: toString");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Convertit un nombre en signal chaîne.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs chaîne], 
  [Type], [#raw("toString");], 
  [Libellé], [To String], 
)
  #strong[Description];

 Met en forme son entrée numérique avec le paramètre Format et produit le texte sous forme de signal chaîne. Une entrée booléenne devient true ou false.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique.], [left], [x\=0, y\=30], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal chaîne.], [right], [x\=100, y\=30], 
)
 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("Format");], [%g], [Format contenant exactement une conversion numérique (%d, %i, %u, %x, %X, %o, %f, %e, %g et leurs formes majuscules, avec drapeaux, largeur et précision). Défaut %g.], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Format"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [toString], 
  [Famille], [Blocs chaîne], 
  [Taille graphique], [100 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [aucun], 
  [Type de données signaux], [entrée numérique, sortie chaîne], 
)
 #strong[Algorithmes];

 

- Bloc algébrique à traversée directe.
- Un Format invalide arrête la simulation à l initialisation avec un diagnostic.
- Les conversions entières arrondissent la valeur à l entier le plus proche. #strong[Équation ou règle];

 #latex("y = \\operatorname{sprintf}(\\text{Format},\\,u)"); #strong[Capacités et limites];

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
