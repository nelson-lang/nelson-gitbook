#import "../nelson_help.typ": *

= UniformRandomNumber <nflow_blocks:source.UniformRandomNumber>


#block-icon(image("UniformRandomNumber.svg"))

Génère un bruit pseudo-aléatoire déterministe.

== Syntaxe

- #raw("Block type: UniformRandomNumber");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Génère un bruit pseudo-aléatoire déterministe.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("UniformRandomNumber");], 
  [Libellé], [Noise], 
)
  #strong[Description];

 Génère un bruit pseudo-aléatoire déterministe.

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
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Amplitude"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [UniformRandomNumber], 
  [Famille], [Blocs sources], 
  [Taille graphique], [80 x 80], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT sans entrée.
- Met à jour rngState avec un générateur congruentiel linéaire et le projette approximativement dans \[-Amplitude, Amplitude\].
- rngState vaut initialement 1. #strong[Équation ou règle];

 #latex("y = Amplitude\\left(\\frac{2\\,rng}{4294967295} - 1\\right)"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/UniformRandomNumber.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.Sin>)[Sin];, #nlink(<nflow_blocks:source.chirp>)[chirp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
