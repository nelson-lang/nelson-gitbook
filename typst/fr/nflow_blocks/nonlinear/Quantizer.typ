#import "../nelson_help.typ": *

= Quantizer <nflow_blocks:nonlinear.Quantizer>


#block-icon(image("Quantizer.svg"))

Arrondit l entrée au plus proche intervalle.

== Syntaxe

- #raw("Block type: Quantizer");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Arrondit l entrée au plus proche intervalle.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("Quantizer");], 
  [Libellé], [Quantizer], 
)
  #strong[Description];

 Arrondit l entrée au plus proche intervalle.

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
  [#raw("QuantizationInterval");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("QuantizationInterval"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Quantizer], 
  [Famille], [Blocs non linéaires], 
  [Taille graphique], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique. L entrée 1 est requise.
- QuantizationInterval est converti en abs(QuantizationInterval); les valeurs sous 1e-12 sont remplacées par 1. #strong[Équation ou règle];

 #latex("y = QuantizationInterval\\,\\operatorname{round}\\left(\\frac{u}{QuantizationInterval}\\right)"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/Quantizer.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter];, #nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
