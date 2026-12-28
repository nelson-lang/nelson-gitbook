#import "../nelson_help.typ": *

= Backlash <nflow_blocks:nonlinear.Backlash>


#block-icon(image("Backlash.svg"))

Modèle un jeu avec une bande morte autour de la sortie précédente.

== Syntaxe

- #raw("Block type: Backlash");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Modèle un jeu avec une bande morte autour de la sortie précédente.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("Backlash");], 
  [Libellé], [Backlash], 
)
  #strong[Description];

 Modèle un jeu avec une bande morte autour de la sortie précédente.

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

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("BacklashWidth");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("BacklashWidth"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Backlash], 
  [Famille], [Blocs non linéaires], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface la sortie mémorisée.
- OUTPUT émet la valeur mémorisée. UPDATE ne bouge que lorsque l entrée sort de BacklashWidth \/ 2 autour de la valeur stockée.
- BacklashWidth est contraint a une valeur positive ou nulle. #strong[Équation ou règle];

 y follows u outside the +\/- BacklashWidth\/2 band

 #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/Backlash.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];, #nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
