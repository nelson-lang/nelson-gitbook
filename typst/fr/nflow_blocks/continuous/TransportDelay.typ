#import "../nelson_help.typ": *

= TransportDelay <nflow_blocks:continuous.TransportDelay>


#block-icon(image("TransportDelay.svg"))

Retarde un signal avec un tampon circulaire.

== Syntaxe

- #raw("Block type: TransportDelay");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Retarde un signal avec un tampon circulaire.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("TransportDelay");], 
  [Libellé], [Delay], 
)
  #strong[Description];

 Retarde un signal avec un tampon circulaire.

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
  [#raw("DelayTime");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("DelayTime"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [TransportDelay], 
  [Famille], [Blocs continus], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT alloue un tampon depuis DelayTime \/ dt avec au moins un échantillon.
- OUTPUT émet la valeur retardée courante. UPDATE stocke l entrée courante et avance l index. #strong[Équation ou règle];

 #latex("y(t) \\approx u(t - DelayTime)"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/TransportDelay.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.Delay>)[Delay];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
