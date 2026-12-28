#import "../nelson_help.typ": *

= UnaryMinus <nflow_blocks:math.UnaryMinus>


#block-icon(image("UnaryMinus.svg"))

Inverse le signe du signal d entrée.

== Syntaxe

- #raw("Block type: UnaryMinus");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Inverse le signe du signal d entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("UnaryMinus");], 
  [Libellé], [Negate], 
)
  #strong[Description];

 Inverse le signe du signal d entrée.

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
  [Type de bloc], [UnaryMinus], 
  [Famille], [Blocs mathématiques], 
  [Taille graphique], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique. L entrée 1 est requise.
- Produit l oppose arithmétique de l entrée. #strong[Équation ou règle];

 #latex("y = -u"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/UnaryMinus.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Gain>)[Gain];, #nlink(<nflow_blocks:math.Sum>)[Sum];, #nlink(<nflow_blocks:math.Abs>)[Abs];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
