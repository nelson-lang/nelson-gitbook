#import "../nelson_help.typ": *

= DiscreteDerivative <nflow_blocks:discrete.DiscreteDerivative>


#block-icon(image("DiscreteDerivative.svg"))

Dérivée en temps discret : y(k) \= K u(k)\/Ts - K u(k-1)\/Ts.

== Syntaxe

- #raw("Type de bloc: DiscreteDerivative");

== Argument d'entrée

/ ports d'entrée: 1 port d'entrée : le signal à filtrer (scalaire ou vecteur, élément par élément).

== Argument de sortie

/ ports de sortie: 1 port de sortie, de la largeur de l'entrée.

== Description

Dérivée en temps discret : y(k) \= K u(k)\/Ts - K u(k-1)\/Ts.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("DiscreteDerivative");], 
  [Libellé], [Discrete Derivative], 
)
  #strong[Description];

 Le bloc suit l'équation du bloc du standard de fait : à chaque instant d'échantillonnage, y(k) \= K u(k)\/Ts - x(k) et x(k+1) \= K u(k)\/Ts, où x est l'entrée pondérée précédente K u\/Ts et ICPrevScaledInput sa valeur initiale. Après le premier échantillon, y(k) \= K (u(k) - u(k-1)) \/ Ts.

 La sortie lit l'entrée courante (transmission directe) et est maintenue entre deux instants d'échantillonnage. Auto-cadencé : le bloc garde sa période dans un sous-système.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("gainval");], [1], [Gain K.], 
  [#raw("ICPrevScaledInput");], [0], [Valeur initiale de l'entrée pondérée précédente K u\/Ts : un scalaire, ou une valeur par élément.], 
  [#raw("SampleTime");], [-1], [Période d'échantillonnage Ts en secondes : -1 hérite du pas du modèle ; elle doit être finie.], 
)
 #strong[Algorithmes];

 

- INIT charge ICPrevScaledInput ; une longueur autre que 1 ou la largeur du signal, ou une SampleTime infinie, est une erreur.
- ALGEBRAIC calcule y à un instant d'échantillonnage et la maintient entre deux ; UPDATE range K u\/Ts à l'instant d'échantillonnage. #strong[Équation ou règle];

 #latex("y(k) = \\frac{K\\,u(k)}{T_s} - x(k), \\quad x(k+1) = \\frac{K\\,u(k)}{T_s}, \\quad x(0) = ICPrevScaledInput"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteDerivative.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.Derivative>)[Derivative];, #nlink(<nflow_blocks:discrete.Difference>)[Difference];, #nlink(<nflow_blocks:discrete.DiscreteFilter>)[DiscreteFilter];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
