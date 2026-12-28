#import "../nelson_help.typ": *

= StateSpace <nflow_blocks:continuous.StateSpace>


#block-icon(image("StateSpace.svg"))

Implémente un modèle d état continu scalaire.

== Syntaxe

- #raw("Block type: StateSpace");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Implémente un modèle d état continu scalaire.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("StateSpace");], 
  [Libellé], [State-Space], 
)
  #strong[Description];

 Implémente un modèle d état continu scalaire.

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
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=160, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("A");], [1], 
  [#raw("B");], [1], 
  [#raw("C");], [1], 
  [#raw("D");], [1], 
  [#raw("InitialCondition");], [0], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("A");
- #raw("B");
- #raw("C");
- #raw("D");
- #raw("InitialCondition"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [StateSpace], 
  [Famille], [Blocs continus], 
  [Taille graphique], [160 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface l état et la sortie.
- OUTPUT émet C\*x + D\*u. UPDATE avance x par intégration d Euler x +\= dt\*(A\*x + B\*u). #strong[Équation ou règle];

 #latex("\\frac{dx}{dt} = A x + B u,\\quad y = C x + D u"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/StateSpace.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];, #nlink(<nflow_blocks:discrete.DiscreteStateSpace>)[DiscreteStateSpace];, #nlink(<nflow_blocks:continuous.Integrator>)[Integrator];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
