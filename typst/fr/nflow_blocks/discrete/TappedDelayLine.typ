#import "../nelson_help.typ": *

= TappedDelayLine <nflow_blocks:discrete.TappedDelayLine>


#block-icon(image("TappedDelayLine.svg"))

Sort les N derniers échantillons d’un signal scalaire sous forme de vecteur.

== Syntaxe

- #raw("Block type: TappedDelayLine");

== Argument d'entrée

/ u: Signal numérique scalaire.

== Argument de sortie

/ y: Vecteur des N échantillons retardés (N + 1 avec includeCurrent).

== Description

Sort les N derniers échantillons d’un signal scalaire sous forme de vecteur.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("TappedDelayLine");], 
  [Libellé], [Tapped Delay], 
)
  #strong[Description];

 Le bloc échantillonne son entrée scalaire à sa propre période et sort les N échantillons précédents dans un vecteur. Entre deux instants d’échantillonnage, la sortie est maintenue.

 Avec includeCurrent activé, l’échantillon courant est ajouté : en dernier avec Oldest, en premier avec Newest. Le bloc lit alors directement son entrée ; sinon il rompt une boucle algébrique.

 Les ports de sortie du code généré sont out\_\<id\>, out\_\<id\>\_p1, ... (un par élément).

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("NumDelays");], [4], [Nombre de retards N : un entier positif (le -1 du standard de fait, qui déduit N, n’est pas pris en charge).], 
  [#raw("vinit");], [0], [Valeur des échantillons avant le premier instant (un scalaire fini).], 
  [#raw("DelayOrder");], [Oldest], [Oldest : l’échantillon le plus ancien en premier ; Newest : le plus récent en premier.], 
  [#raw("includeCurrent");], [off], [on : ajoute l’entrée courante à la sortie.], 
  [#raw("samptime");], [-1], [Période d’échantillonnage en secondes ; -1 prend le pas de base.], 
)
 #strong[Algorithmes];

 

- À chaque instant k, l’historique contient u(k-1), ..., u(k-N) ; la sortie en est tirée (avec u(k) si includeCurrent), puis u(k) entre dans l’historique.
- Une entrée vectorielle, un NumDelays qui n’est pas un entier positif, un DelayOrder inconnu ou une période ni égale à -1 ni positive sont des erreurs. #strong[Équation ou règle];

 #latex("y = \\left[u(k-N), \\dots, u(k-1)\\right] \\ \\text{(Oldest)}, \\quad y = \\left[u(k-1), \\dots, u(k-N)\\right] \\ \\text{(Newest)}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/TappedDelayLine.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.Delay>)[Delay];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
