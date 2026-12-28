#import "../nelson_help.typ": *

= UnitDelay <nflow_blocks:discrete.UnitDelay>


#block-icon(image("UnitDelay.svg"))

Retarde l entrée d une mise à jour.

== Syntaxe

- #raw("Block type: UnitDelay");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Retarde l entrée d une mise à jour.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("UnitDelay");], 
  [Libellé], [Unit Delay], 
)
  #strong[Description];

 Retarde l entrée d une mise à jour.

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
  [#raw("InitialCondition");], [0], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("InitialCondition"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [UnitDelay], 
  [Famille], [Blocs discrets], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT stocke InitialCondition.
- OUTPUT émet la valeur mémorisée. UPDATE stocke l entrée courante pour la prochaine phase OUTPUT. #strong[Équation ou règle];

 #latex("y_k = u_{k-1}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/UnitDelay.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.Delay>)[Delay];, #nlink(<nflow_blocks:discrete.Difference>)[Difference];, #nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
