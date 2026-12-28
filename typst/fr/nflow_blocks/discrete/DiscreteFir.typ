#import "../nelson_help.typ": *

= DiscreteFir <nflow_blocks:discrete.DiscreteFir>


#block-icon(image("DiscreteFir.svg"))

Filtre à réponse impulsionnelle finie : y(k) \= h0 u(k) + h1 u(k-1) + ... + hn u(k-n).

== Syntaxe

- #raw("Type de bloc: DiscreteFir");

== Argument d'entrée

/ ports d'entrée: 1 port d'entrée : le signal à filtrer (scalaire ou vecteur, élément par élément).

== Argument de sortie

/ ports de sortie: 1 port de sortie, de la largeur de l'entrée.

== Description

Filtre à réponse impulsionnelle finie : y(k) \= h0 u(k) + h1 u(k-1) + ... + hn u(k-n).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("DiscreteFir");], 
  [Libellé], [Discrete FIR Filter], 
)
  #strong[Description];

 Coefficients est la réponse impulsionnelle h0, h1, ..., hn, en puissances croissantes de z^-1 (forme directe). Le bloc est le DiscreteFilter de numérateur Coefficients et de dénominateur 1.

 Le bloc exécute le noyau de DiscreteTransferFcn : ses paramètres deviennent une fonction de transfert en z (normalisée par le premier coefficient du dénominateur), évaluée par la récurrence en forme directe I à chaque instant d'échantillonnage et maintenue entre deux instants. La sortie lit l'entrée courante (transmission directe quand le premier coefficient du numérateur est non nul). Auto-cadencé : le bloc garde sa période dans un sous-système.

 InitialStates sont les entrées précédentes u(-1), u(-2), ..., u(-n) : un scalaire les fixe toutes.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("Coefficients");], [\[0.5, 0.5\]], [Coefficients du filtre h0, h1, ... en puissances croissantes de z^-1.], 
  [#raw("InitialStates");], [0], [Les entrées précédentes u(-1), ..., u(-n) : un scalaire ou n valeurs.], 
  [#raw("SampleTime");], [-1], [Période d'échantillonnage en secondes : -1 hérite du pas du modèle, inf est une période constante (un seul échantillon), un texte est évalué sur les variables du modèle.], 
)
 #strong[Algorithmes];

 

- INIT charge les entrées précédentes ; des Coefficients vides ou un InitialStates d'une autre longueur que 1 ou n est une erreur.
- ALGEBRAIC calcule la somme à un instant d'échantillonnage et la maintient entre deux ; UPDATE décale l'historique des entrées. #strong[Équation ou règle];

 #latex("y(k) = \\sum_{i=0}^{n} h_i \\, u(k-i)"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.DiscreteFilter>)[DiscreteFilter];, #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];, #nlink(<nflow_blocks:discrete.Delay>)[Delay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
