#import "../nelson_help.typ": *

= DiscreteStateSpace <nflow_blocks:discrete.DiscreteStateSpace>


#block-icon(image("DiscreteStateSpace.svg"))

Implémente un modèle d état discret scalaire.

== Syntaxe

- #raw("Block type: DiscreteStateSpace");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Implémente un modèle d état discret scalaire.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("DiscreteStateSpace");], 
  [Libellé], [Discrète State-Space], 
)
  #strong[Description];

 Implémente un modèle d état discret scalaire.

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
  [#raw("A");], [1], 
  [#raw("B");], [1], 
  [#raw("C");], [1], 
  [#raw("D");], [0], 
  [#raw("SampleTime");], [0.1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("A");
- #raw("B");
- #raw("C");
- #raw("D");
- #raw("SampleTime"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DiscreteStateSpace], 
  [Famille], [Blocs discrets], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT remet a zéro l état, la sortie, le prochain instant et SampleTime.
- OUTPUT émet la sortie mémorisée. UPDATE s exécute aux instants d échantillonnage.
- A la mise à jour, y \= C\*x + D\*u et x\_next \= A\*x + B\*u. SampleTime : -1 (hérité) et 0 (continu) échantillonnent au pas de base, inf (constant) échantillonne une fois puis maintient ; il n'y a pas de borne inférieure. #strong[Équation ou règle];

 #latex("y_k = Cx_k + Du_k,\\quad x_{k+1} = Ax_k + Bu_k"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteStateSpace.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];, #nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
