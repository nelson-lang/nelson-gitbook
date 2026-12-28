#import "../nelson_help.typ": *

= chirp <nflow_blocks:source.chirp>


#block-icon(image("chirp.svg"))

Génère un chirp sinusoidal de f1 a f2.

== Syntaxe

- #raw("Block type: chirp");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Génère un chirp sinusoidal de f1 a f2.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("chirp");], 
  [Libellé], [Chirp], 
)
  #strong[Description];

 Génère un chirp sinusoidal de f1 a f2.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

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
  [#raw("Amplitude");], [1], 
  [#raw("f1");], [1], 
  [#raw("f2");], [10], 
  [#raw("T");], [10], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Amplitude");
- #raw("f1");
- #raw("f2");
- #raw("T"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [chirp], 
  [Famille], [Blocs sources], 
  [Taille graphique], [80 x 80], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT sans entrée.
- Le runtime natif dérive k depuis f1, f2 et max(T, 0.001).
- k n'est pas un paramètre : le handler natif calcule la vitesse de balayage k \= (f2 - f1) \/ T. #strong[Équation ou règle];

 #latex("y = Amplitude\\,\\sin\\left(2\\pi\\left(f_1 t + \\frac{1}{2} k t^2\\right)\\right)"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/chirp.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.Sin>)[Sin];, #nlink(<nflow_blocks:source.UniformRandomNumber>)[UniformRandomNumber];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
