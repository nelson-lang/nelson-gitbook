#import "../nelson_help.typ": *

= TransferFcn <nflow_blocks:continuous.TransferFcn>


#block-icon(image("TransferFcn.svg"))

Implémente une approximation de fonction de transfert continue.

== Syntaxe

- #raw("Block type: TransferFcn");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Implémente une approximation de fonction de transfert continue.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("TransferFcn");], 
  [Libellé], [Transfer Fn], 
)
  #strong[Description];

 Implémente une approximation de fonction de transfert continue.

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
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=85, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Numerator");], [\[1\]], 
  [#raw("Denominator");], [\[1 1\]], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Numerator");
- #raw("Denominator"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [TransferFcn], 
  [Famille], [Blocs continus], 
  [Taille graphique], [85 x 80], 
  [Phases], [INIT, OUTPUT, ALGEBRAIC, UPDATE], 
  [Traversée directe], [oui], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT normalise les coefficients et efface les historiques.
- OUTPUT émet la sortie directe\/mémorisée; ALGEBRAIC est present pour la résolution avec transmission directe.
- UPDATE avance les historiques internes avec l entrée et dt. #strong[Équation ou règle];

 #latex("y \\approx \\frac{Numerator(s)}{Denominator(s)}\\,u"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/TransferFcn.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];, #nlink(<nflow_blocks:continuous.Integrator>)[Integrator];, #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];, #nlink(<nflow_blocks:continuous.lpf>)[lpf];, #nlink(<nflow_blocks:continuous.hpf>)[hpf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
