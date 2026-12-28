#import "../nelson_help.typ": *

= DeadZone <nflow_blocks:nonlinear.DeadZone>


#block-icon(image("DeadZone.svg"))

Supprime les valeurs dans une zone morte.

== Syntaxe

- #raw("Block type: DeadZone");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Supprime les valeurs dans une zone morte.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("DeadZone");], 
  [Libellé], [Dead Zone], 
)
  #strong[Description];

 Supprime les valeurs dans une zone morte.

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
  [#raw("LowerValue");], [-1], 
  [#raw("UpperValue");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LowerValue");
- #raw("UpperValue"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DeadZone], 
  [Famille], [Blocs non linéaires], 
  [Taille graphique], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique. Le premier port d entrée est requis.
- Les entrées sous LowerValue produisent u - LowerValue, celles au-dessus de UpperValue produisent u - UpperValue, et les valeurs dans la bande produisent 0. #strong[Équation ou règle];

 #latex("y = 0\\quad \\mathrm{for}\\quad LowerValue \\le u \\le UpperValue"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/DeadZone.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.Backlash>)[Backlash];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
