#import "../nelson_help.typ": *

= Saturate <nflow_blocks:nonlinear.Saturate>


#block-icon(image("Saturate.svg"))

Borne l entrée entre LowerLimit et UpperLimit.

== Syntaxe

- #raw("Block type: Saturate");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Borne l entrée entre LowerLimit et UpperLimit.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("Saturate");], 
  [Libellé], [Saturation], 
)
  #strong[Description];

 Borne l entrée entre LowerLimit et UpperLimit.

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
  [#raw("LowerLimit");], [-1], 
  [#raw("UpperLimit");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LowerLimit");
- #raw("UpperLimit"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Saturate], 
  [Famille], [Blocs non linéaires], 
  [Taille graphique], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique. L entrée 1 est requise.
- LowerLimit et UpperLimit sont résolus numériquement; les valeurs natives par défaut sont moins et plus l infini. #strong[Équation ou règle];

 #latex("y = \\operatorname{clamp}(u,\\,LowerLimit,\\,UpperLimit)"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/Saturate.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];, #nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter];, #nlink(<nflow_blocks:math.MinMax>)[MinMax];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
