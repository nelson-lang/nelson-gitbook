#import "../nelson_help.typ": *

= DiscreteTransferFcn <nflow_blocks:discrete.DiscreteTransferFcn>


#block-icon(image("DiscreteTransferFcn.svg"))

Implémente une fonction de transfert discrète.

== Syntaxe

- #raw("Block type: DiscreteTransferFcn");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Implémente une fonction de transfert discrète.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("DiscreteTransferFcn");], 
  [Libellé], [Discrète TF], 
)
  #strong[Description];

 Implémente une fonction de transfert discrète.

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
  [#raw("Numerator");], [\[1\]], 
  [#raw("Denominator");], [\[1 -0.5\]], 
  [#raw("SampleTime");], [0.1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Numerator");
- #raw("Denominator");
- #raw("SampleTime"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DiscreteTransferFcn], 
  [Famille], [Blocs discrets], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT normalise numérateur et dénominateur par le premier coefficient de Denominator et efface les historiques.
- OUTPUT émet la sortie mémorisée. UPDATE échantillonne a SampleTime, décale les historiques et évalue la récurrence.
- Un numérateur vide vaut \[0\], un dénominateur vide vaut \[1\]. SampleTime : -1 (hérité) et 0 (continu) échantillonnent au pas de base, inf (constant) échantillonne une fois puis maintient ; il n'y a pas de borne inférieure. #strong[Équation ou règle];

 discrete transfer-function recurrence

 #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.DiscreteStateSpace>)[DiscreteStateSpace];, #nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
