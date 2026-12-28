#import "../nelson_help.typ": *

= DiscreteIntegrator <nflow_blocks:discrete.DiscreteIntegrator>


#block-icon(image("DiscreteIntegrator.svg"))

Intègre ou accumule un signal en temps discret.

== Syntaxe

- #raw("Type de bloc: DiscreteIntegrator");

== Argument d'entrée

/ u: Signal numérique u (scalaire ou vecteur).
/ reset: Ligne de réinitialisation externe, lorsque ExternalReset ne vaut pas none.
/ x0: Condition initiale, lorsque InitialConditionSource vaut external.

== Argument de sortie

/ y: Signal numérique y.
/ sat: Port de saturation, lorsque ShowSaturationPort est activé : 1 à la limite haute, -1 à la limite basse, 0 sinon.
/ state: Port d’état, lorsque ShowStatePort est activé : l’état avant une réinitialisation.

== Description

Intègre ou accumule un signal en temps discret.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("DiscreteIntegrator");], 
  [Libellé], [Discrete-Time Integrator], 
)
  #strong[Description];

 Le bloc intègre (méthodes Integration, pas T \= SampleTime) ou accumule (méthodes Accumulation, pas 1) son entrée, multipliée par gainval, à chaque instant d’échantillonnage. Entre deux échantillons, les sorties sont maintenues.

 Les ports d’entrée suivent l’ordre u, reset, x0 et les ports de sortie y, sat, state ; seuls les ports demandés par les paramètres sont affichés.

 Une méthode Forward Euler sans réinitialisation ni condition initiale externe répond depuis son état et rompt une boucle algébrique ; les autres configurations lisent leurs entrées courantes.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("IntegratorMethod");], [Integration: Forward Euler], [Integration: ou Accumulation: suivi de Forward Euler, Backward Euler ou Trapezoidal.], 
  [#raw("gainval");], [1], [Gain K appliqué à l’entrée.], 
  [#raw("InitialCondition");], [0], [État initial : un scalaire, ou une valeur par élément.], 
  [#raw("InitialConditionSource");], [internal], [internal : InitialCondition ; external : l’entrée x0, lue au premier échantillon et à chaque réinitialisation.], 
  [#raw("ExternalReset");], [none], [none, rising, falling, either (fronts de la ligne reset), level (tant qu’elle est non nulle, sortie maintenue à la condition initiale) ou sampled level (tant qu’elle est non nulle, l’état repart de la condition initiale).], 
  [#raw("LimitOutput");], [off], [on : limite la sortie et l’état à \[LowerSaturationLimit, UpperSaturationLimit\].], 
  [#raw("UpperSaturationLimit");], [inf], [Limite haute.], 
  [#raw("LowerSaturationLimit");], [-inf], [Limite basse (pas au-dessus de la limite haute).], 
  [#raw("ShowSaturationPort");], [off], [on : ajoute la sortie sat.], 
  [#raw("ShowStatePort");], [off], [on : ajoute la sortie state.], 
  [#raw("SampleTime");], [1], [Période d’échantillonnage en secondes ; -1 et 0 prennent le pas de base ; inf seulement avec une méthode Accumulation.], 
)
 #strong[Algorithmes];

 

- Avec h \= K\*T (Integration) ou h \= K (Accumulation) : Forward Euler y(n) \= x(n), x(n+1) \= x(n) + h\*u(n) ; Backward Euler y(n) \= x(n) + h\*u(n), x(n+1) \= y(n) ; Trapezoidal y(n) \= x(n) + h\/2\*u(n), x(n+1) \= y(n) + h\/2\*u(n).
- Une réinitialisation remplace x(n) par la condition initiale avant le calcul de la sortie.
- Une méthode, un mode de réinitialisation ou une valeur booléenne inconnus, une limite basse au-dessus de la limite haute, ou un InitialCondition dont la longueur n’est ni 1 ni la largeur du signal sont des erreurs. #strong[Équation ou règle];

 #latex("x(n+1) = x(n) + K\\,T\\,u(n), \\quad y(n) = x(n) \\quad \\text{(Forward Euler)}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteIntegrator.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.Integrator>)[Integrator];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
