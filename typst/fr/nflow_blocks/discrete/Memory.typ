#import "../nelson_help.typ": *

= Memory <nflow_blocks:discrete.Memory>


#block-icon(image("Memory.svg"))

Produit son entrée du pas majeur précédent.

== Syntaxe

- #raw("Type de bloc: Memory");

== Argument d'entrée

/ u: Signal numérique u (scalaire ou vecteur).

== Argument de sortie

/ y: L’entrée du pas majeur précédent.

== Description

Produit son entrée du pas majeur précédent.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs discrets], 
  [Type], [#raw("Memory");], 
  [Libellé], [Memory], 
)
  #strong[Description];

 Le bloc retient son entrée pendant un pas majeur : sa sortie est l’entrée du pas majeur précédent, et InitialCondition au premier pas. Il n’a pas de traversée directe : il rompt donc une boucle algébrique.

 Avec InheritSampleTime activé, le bloc prend la période d’échantillonnage du bloc qui pilote son entrée lorsque celui-ci déclare un SampleTime positif ; il retarde alors d’un échantillon à cette cadence. Seul le pilote direct est examiné : un pilote qui hérite lui-même de sa cadence, ou situé à un autre niveau de sous-système, laisse le bloc s’exécuter à chaque pas majeur.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("InitialCondition");], [0], [Sortie au premier pas : un scalaire, ou une valeur par élément du signal.], 
  [#raw("InheritSampleTime");], [off], [off : le bloc s’exécute à chaque pas majeur ; on : il prend la période positive de son pilote.], 
)
 #strong[Algorithmes];

 

- INIT charge InitialCondition ; un InitialCondition dont la longueur n’est ni 1 ni la largeur du signal est une erreur.
- OUTPUT écrit la valeur mémorisée ; UPDATE mémorise l’entrée courante (à chaque instant d’échantillonnage de la cadence héritée, s’il y en a une). #strong[Équation ou règle];

 #latex("y_n = u_{n-1}, \\quad y_0 = InitialCondition"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/Memory.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:discrete.Delay>)[Delay];, #nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
