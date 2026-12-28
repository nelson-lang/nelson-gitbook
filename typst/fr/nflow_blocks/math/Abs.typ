#import "../nelson_help.typ": *

= Abs <nflow_blocks:math.Abs>


#block-icon(image("Abs.svg"))

Produit la valeur absolue de son entrée.

== Syntaxe

- #raw("Block type: Abs");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Produit la valeur absolue de son entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("Abs");], 
  [Libellé], [Abs], 
)
  #strong[Description];

 Produit la valeur absolue de son entrée.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=80, y\=40], 
)
 #strong[Paramètres];

 Aucun paramètre de bloc n est déclaré dans le manifest.

 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Abs], 
  [Famille], [Blocs mathématiques], 
  [Taille graphique], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique. Le premier port d entrée doit être connecté.
- Calcule abs(u) et laisse la sortie précédente inchangée lorsque l entrée requise est absente. #strong[Équation ou règle];

 #latex("y = |u|"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Abs.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.UnaryMinus>)[UnaryMinus];, #nlink(<nflow_blocks:math.MinMax>)[MinMax];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
