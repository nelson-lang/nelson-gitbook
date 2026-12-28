#import "../nelson_help.typ": *

= ZeroOrderHold <nflow_blocks:discrete.ZeroOrderHold>


#block-icon(image("ZeroOrderHold.svg"))

Échantillonne une entrée et conserve la dernière valeur.

== Syntaxe

- #raw("Block type: ZeroOrderHold");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Échantillonne une entrée et conserve la dernière valeur.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("ZeroOrderHold");], 
  [Libellé], [ZOH], 
)
  #strong[Description];

 Échantillonne une entrée et conserve la dernière valeur.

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
  [Type de bloc], [ZeroOrderHold], 
  [Famille], [Blocs discrets], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface la sortie mémorisée et planifie l échantillonnage.
- OUTPUT émet la sortie mémorisée. UPDATE échantillonne lorsque t atteint le prochain instant.
- SampleTime : -1 (hérité) et 0 (continu) échantillonnent au pas de base, inf (constant) échantillonne une fois puis maintient ; il n'y a pas de borne inférieure. #strong[Équation ou règle];

 #latex("y(t) = u(t_k),\\quad t_k \\le t"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/ZeroOrderHold.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.foh>)[foh];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:discrete.Delay>)[Delay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
