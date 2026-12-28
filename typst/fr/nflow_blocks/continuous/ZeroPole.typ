#import "../nelson_help.typ": *

= ZeroPole <nflow_blocks:continuous.ZeroPole>


#block-icon(image("ZeroPole.svg"))

Fonction de transfert continue donnée par ses zéros, ses pôles et son gain.

== Syntaxe

- #raw("Type de bloc: ZeroPole");

== Argument d'entrée

/ ports d'entrée: 1 port d'entrée (scalaire ou vecteur, élément par élément).

== Argument de sortie

/ ports de sortie: 1 port de sortie, de la largeur de l'entrée.

== Description

Fonction de transfert continue donnée par ses zéros, ses pôles et son gain.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("ZeroPole");], 
  [Libellé], [Zero-Pole], 
)
  #strong[Description];

 La fonction de transfert vaut Gain (s - z1)...(s - zm) \/ ((s - p1)...(s - pn)). Zeros et Poles sont des valeurs réelles ou complexes : un nombre, un vecteur, ou un texte comme \[-1+2i, -1-2i\] (i ou j, après un nombre ou seul, aussi avec des variables : -a + w\*1i). Les valeurs complexes vont par paires conjuguées, pour que les polynômes soient réels. Il y a au plus autant de zéros que de pôles.

 Avant une simulation, une linéarisation ou une génération de code, le moteur développe le bloc en TransferFcn de ces polynômes (même identifiant de bloc) : il se comporte alors exactement comme ce TransferFcn, avec ses états continus.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("Zeros");], [\[1\]], [Zéros z1, ..., zm (réels, ou complexes par paires conjuguées).], 
  [#raw("Poles");], [\[0, -1\]], [Pôles p1, ..., pn (réels, ou complexes par paires conjuguées), n \>\= m.], 
  [#raw("Gain");], [1], [Gain K, un scalaire réel.], 
)
 #strong[Algorithmes];

 

- La passe structurelle du moteur remplace le bloc par un TransferFcn de Numerator \= Gain \* poly(Zeros) et Denominator \= poly(Poles) ; plus de zéros que de pôles, des valeurs complexes sans leur conjuguée ou un Gain non scalaire arrête l'exécution avec une erreur qui nomme le bloc.
- Le TransferFcn exécute ensuite ses phases habituelles (INIT, OUTPUT, ALGEBRAIC, UPDATE, DERIVATIVE). #strong[Équation ou règle];

 #latex("H(s) = K \\frac{(s - z_1) \\cdots (s - z_m)}{(s - p_1) \\cdots (s - p_n)}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/ZeroPole.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];, #nlink(<nflow_blocks:discrete.DiscreteZeroPole>)[DiscreteZeroPole];, #nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
