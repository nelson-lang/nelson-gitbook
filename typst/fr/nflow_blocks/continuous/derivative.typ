#import "../nelson_help.typ": *

= Derivative <nflow_blocks:continuous.Derivative>


#block-icon(image("Derivative.svg"))

Estime la dérivée temporelle d une entrée.

== Syntaxe

- #raw("Block type: Derivative");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Estime la dérivée temporelle d une entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("Derivative");], 
  [Libellé], [Derivative], 
)
  #strong[Description];

 Estime la dérivée temporelle d une entrée.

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
  [Type de bloc], [Derivative], 
  [Famille], [Blocs continus], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface l entrée précédente et la sortie dérivée.
- OUTPUT émet la dérivée mémorisée. UPDATE calcule (u - précédent) \/ dt et stocke u.
- Si dt n est pas positif, la mise à jour utilise 0. #strong[Équation ou règle];

 #latex("y_k = \\frac{u_k - u_{k-1}}{dt}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/Derivative.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.Integrator>)[Integrator];, #nlink(<nflow_blocks:continuous.hpf>)[hpf];, #nlink(<nflow_blocks:continuous.lpf>)[lpf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
