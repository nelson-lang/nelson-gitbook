#import "../nelson_help.typ": *

= Integrator <nflow_blocks:continuous.Integrator>


#block-icon(image("Integrator.svg"))

Intègre l entrée dans le temps avec bornes optionnelles.

== Syntaxe

- #raw("Block type: Integrator");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Intègre l entrée dans le temps avec bornes optionnelles.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("Integrator");], 
  [Libellé], [Integrator], 
)
  #strong[Description];

 Intègre l entrée dans le temps avec bornes optionnelles.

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
  [#raw("ExternalReset");], [none], 
  [#raw("InitialConditionSource");], [internal], 
  [#raw("LowerSaturationLimit");], [-inf], 
  [#raw("UpperSaturationLimit");], [inf], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("InitialCondition");
- #raw("ExternalReset");
- #raw("InitialConditionSource");
- #raw("LowerSaturationLimit");
- #raw("UpperSaturationLimit"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Integrator], 
  [Famille], [Blocs continus], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT borne InitialCondition entre LowerSaturationLimit et UpperSaturationLimit.
- OUTPUT émet l état courant. UPDATE ajoute dt \* entrée et borne le résultat.
- Les valeurs natives par défaut pour LowerSaturationLimit et UpperSaturationLimit sont moins et plus l infini. #strong[Équation ou règle];

 #latex("x_{k+1} = \\operatorname{clamp}(x_k + dt\\,u_k,\\,LowerSaturationLimit,\\,UpperSaturationLimit),\\quad y = x"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/Integrator.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.Derivative>)[Derivative];, #nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];, #nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];, #nlink(<nflow_blocks:continuous.PID1dof>)[PID1dof];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
