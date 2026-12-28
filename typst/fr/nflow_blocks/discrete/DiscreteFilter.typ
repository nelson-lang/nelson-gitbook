#import "../nelson_help.typ": *

= DiscreteFilter <nflow_blocks:discrete.DiscreteFilter>


#block-icon(image("DiscreteFilter.svg"))

Filtre discret dont le numérateur et le dénominateur sont en puissances croissantes de z^-1.

== Syntaxe

- #raw("Type de bloc: DiscreteFilter");

== Argument d'entrée

/ ports d'entrée: 1 port d'entrée : le signal à filtrer (scalaire ou vecteur, élément par élément).

== Argument de sortie

/ ports de sortie: 1 port de sortie, de la largeur de l'entrée.

== Description

Filtre discret dont le numérateur et le dénominateur sont en puissances croissantes de z^-1.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("DiscreteFilter");], 
  [Libellé], [Discrete Filter], 
)
  #strong[Description];

 Numerator et Denominator sont des coefficients en puissances croissantes de z^-1, comme le standard de fait : \[1 0.4\] sur \[1 -0.5\] vaut (1 + 0.4 z^-1) \/ (1 - 0.5 z^-1). La liste la plus courte est complétée par des zéros à droite. DiscreteTransferFcn lit les mêmes listes en puissances décroissantes de z.

 Le bloc exécute le noyau de DiscreteTransferFcn : ses paramètres deviennent une fonction de transfert en z (normalisée par le premier coefficient du dénominateur), évaluée par la récurrence en forme directe I à chaque instant d'échantillonnage et maintenue entre deux instants. La sortie lit l'entrée courante (transmission directe quand le premier coefficient du numérateur est non nul). Auto-cadencé : le bloc garde sa période dans un sous-système.

 InitialStates sont les états de la réalisation en forme directe II, w(k) \= u(k) - a1 w(k-1) - ... - an w(k-n), y(k) \= b0 w(k) + ... + bn w(k-n) : x(i) \= w(-i) pour i \= 1..n, le plus récent d'abord. Un scalaire fixe tous les états. Ils deviennent les historiques d'entrée et de sortie de la récurrence en forme directe I, qui donne la même sortie.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("Numerator");], [\[1\]], [Coefficients du numérateur b0, b1, ... en puissances croissantes de z^-1.], 
  [#raw("Denominator");], [\[1, 0.5\]], [Coefficients du dénominateur a0, a1, ... en puissances croissantes de z^-1 ; a0 doit être non nul.], 
  [#raw("InitialStates");], [0], [États initiaux de la réalisation en forme directe II : un scalaire ou une valeur par état (n \= longueur de la plus longue liste - 1).], 
  [#raw("SampleTime");], [-1], [Période d'échantillonnage en secondes : -1 hérite du pas du modèle, inf est une période constante (un seul échantillon), un texte est évalué sur les variables du modèle.], 
)
 #strong[Algorithmes];

 

- INIT complète les deux listes à la même longueur, normalise par a0 et charge les historiques donnés par InitialStates. Un a0 nul, un Numerator vide ou un InitialStates d'une autre longueur est une erreur.
- ALGEBRAIC calcule la sortie à un instant d'échantillonnage et la maintient entre deux ; UPDATE décale les historiques à l'instant d'échantillonnage. #strong[Équation ou règle];

 #latex("H(z) = \\frac{b_0 + b_1 z^{-1} + \\dots + b_n z^{-n}}{a_0 + a_1 z^{-1} + \\dots + a_n z^{-n}}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];, #nlink(<nflow_blocks:discrete.DiscreteFir>)[DiscreteFir];, #nlink(<nflow_blocks:discrete.DiscreteZeroPole>)[DiscreteZeroPole];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
