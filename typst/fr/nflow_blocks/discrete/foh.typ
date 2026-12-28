#import "../nelson_help.typ": *

= foh <nflow_blocks:discrete.foh>


#block-icon(image("foh.svg"))

Maintien d ordre un pour valeurs d entrée échantillonnées.

== Syntaxe

- #raw("Block type: foh");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Maintien d ordre un pour valeurs d entrée échantillonnées.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("foh");], 
  [Libellé], [FOH], 
)
  #strong[Description];

 Maintien d ordre un pour valeurs d entrée échantillonnées.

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
  [#raw("SampleTime");], [0.1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("SampleTime"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [foh], 
  [Famille], [Blocs discrets], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface les échantillons précédent\/courant et planifie l échantillonnage.
- OUTPUT émet la sortie maintenue interpolée. UPDATE échantillonne l entrée a SampleTime.
- SampleTime : -1 (hérité) et 0 (continu) échantillonnent au pas de base, inf (constant) échantillonne une fois puis maintient ; il n'y a pas de borne inférieure. #strong[Équation ou règle];

 linear interpolation between sampled values

 #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/foh.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
