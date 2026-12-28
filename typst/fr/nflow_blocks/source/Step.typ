#import "../nelson_help.typ": *

= Step <nflow_blocks:source.Step>


#block-icon(image("Step.svg"))

Passe d’une valeur initiale à une valeur finale à un instant donné.

== Syntaxe

- #raw("Type de bloc: Step");

== Argument de sortie

/ y: Before pour t \< Time, After pour t \>\= Time.

== Description

Passe d’une valeur initiale à une valeur finale à un instant donné.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("Step");], 
  [Libellé], [Step], 
)
  #strong[Description];

 Le bloc produit Before jusqu’à l’instant de l’échelon Time, puis After. Avec les valeurs par défaut (Time 0, Before 0, After 1), c’est l’échelon unité.

 SampleTime 0 (ou -1) donne une sortie continue qui bascule exactement à Time : les solveurs à pas variable s’arrêtent sur cet instant. Un SampleTime positif donne une sortie échantillonnée : la valeur change au premier instant d’échantillonnage égal ou postérieur à Time et elle est maintenue entre deux échantillons. SampleTime inf donne une sortie constante, la valeur à l’instant de départ.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("Time");], [0], [Instant de l’échelon, en secondes.], 
  [#raw("Before");], [0], [Valeur initiale : la sortie pour t \< Time.], 
  [#raw("After");], [1], [Valeur finale : la sortie pour t \>\= Time.], 
  [#raw("SampleTime");], [0], [0 ou -1 : sortie continue ; positif : sortie échantillonnée ; inf : sortie constante.], 
)
 #strong[Algorithmes];

 

- OUTPUT écrit Before ou After ; ZERO\_CROSSING signale l’instant de bascule aux solveurs à pas variable.
- Avec un SampleTime Ts positif, le dernier instant d’échantillonnage vaut t0 + floor((t - t0)\/Ts)\*Ts (t0 l’instant de départ) et la sortie vaut After dès que cet instant a atteint Time.
- Time, Before et After sont réglables depuis un tableau de bord dans le code généré. #strong[Équation ou règle];

 #latex("y(t) = \\begin{cases} Before, & t < Time \\\\ After, & t \\ge Time \\end{cases}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Step.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.Ramp>)[Ramp];, #nlink(<nflow_blocks:source.impulse>)[impulse];, #nlink(<nflow_blocks:source.Constant>)[Constant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [paramètres Before, After et SampleTime],
)

// Auteur: Allan CORNET
