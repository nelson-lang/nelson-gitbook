#import "../nelson_help.typ": *

= Display <nflow_blocks:sink.Display>


#block-icon(image("Display.svg"))

Stocke la dernière valeur d entrée pour affichage.

== Syntaxe

- #raw("Block type: Display");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Description

Stocke la dernière valeur d entrée pour affichage.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs puits], 
  [Type], [#raw("Display");], 
  [Libellé], [Display], 
)
  #strong[Description];

 Stocke la dernière valeur d entrée pour affichage.

 Un signal chaîne est affiché sous forme de texte.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=30], 
)
 #strong[Sortie(s)];

 Ce bloc ne déclare aucune sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Label");], [Display], 
  [#raw("Format");], [short], 
  [#raw("Decimation");], [1], 
  [#raw("Floating");], [false], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Label");
- #raw("Format");
- #raw("Decimation");
- #raw("Floating"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Display], 
  [Famille], [Blocs puits], 
  [Taille graphique], [120 x 60], 
  [Phases], [INIT, AFTER\_STEP], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface le scalaire mémorise.
- AFTER\_STEP échantillonne l entrée 1 selon décimation; les valeurs sous 1 valent 1.
- Le bloc n a pas de port de sortie. #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Display.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Scope>)[Scope];, #nlink(<nflow_blocks:sink.Terminator>)[Terminator];, #nlink(<nflow_blocks:sink.ToFile>)[ToFile];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
