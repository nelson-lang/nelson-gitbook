#import "../nelson_help.typ": *

= DiscreteZeroPole <nflow_blocks:discrete.DiscreteZeroPole>


#block-icon(image("DiscreteZeroPole.svg"))

Fonction de transfert discrète donnée par ses zéros, ses pôles et son gain.

== Syntaxe

- #raw("Type de bloc: DiscreteZeroPole");

== Argument d'entrée

/ ports d'entrée: 1 port d'entrée : le signal à filtrer (scalaire ou vecteur, élément par élément).

== Argument de sortie

/ ports de sortie: 1 port de sortie, de la largeur de l'entrée.

== Description

Fonction de transfert discrète donnée par ses zéros, ses pôles et son gain.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("DiscreteZeroPole");], 
  [Libellé], [Discrete Zero-Pole], 
)
  #strong[Description];

 La fonction de transfert vaut Gain (z - z1)...(z - zm) \/ ((z - p1)...(z - pn)). Zeros et Poles sont des valeurs réelles ou complexes : un nombre, un vecteur, ou un texte comme \[0.3+0.4i, 0.3-0.4i\] (i ou j, après un nombre ou seul, aussi avec des variables : a + w\*1i). Les valeurs complexes vont par paires conjuguées, pour que les polynômes soient réels. Il y a au plus autant de zéros que de pôles.

 À l'initialisation, les zéros et les pôles sont développés en polynômes en z d'un DiscreteTransferFcn. Le bloc exécute le noyau de DiscreteTransferFcn : ses paramètres deviennent une fonction de transfert en z (normalisée par le premier coefficient du dénominateur), évaluée par la récurrence en forme directe I à chaque instant d'échantillonnage et maintenue entre deux instants. La sortie lit l'entrée courante (transmission directe quand le premier coefficient du numérateur est non nul). Auto-cadencé : le bloc garde sa période dans un sous-système.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("Zeros");], [\[1\]], [Zéros z1, ..., zm (réels, ou complexes par paires conjuguées).], 
  [#raw("Poles");], [\[0, 0.5\]], [Pôles p1, ..., pn (réels, ou complexes par paires conjuguées), n \>\= m.], 
  [#raw("Gain");], [1], [Gain K, un scalaire réel.], 
  [#raw("SampleTime");], [-1], [Période d'échantillonnage en secondes : -1 hérite du pas du modèle, inf est une période constante (un seul échantillon), un texte est évalué sur les variables du modèle.], 
)
 #strong[Algorithmes];

 

- INIT développe les zéros et les pôles en polynômes en z ; plus de zéros que de pôles, des valeurs complexes sans leur conjuguée ou un Gain non scalaire est une erreur.
- ALGEBRAIC et UPDATE exécutent la récurrence de DiscreteTransferFcn aux instants d'échantillonnage. #strong[Équation ou règle];

 #latex("H(z) = K \\frac{(z - z_1) \\cdots (z - z_m)}{(z - p_1) \\cdots (z - p_n)}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteTransferFcn.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.ZeroPole>)[ZeroPole];, #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];, #nlink(<nflow_blocks:discrete.DiscreteFilter>)[DiscreteFilter];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
