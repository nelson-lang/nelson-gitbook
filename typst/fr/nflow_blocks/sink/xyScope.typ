#import "../nelson_help.typ": *

= xyScope <nflow_blocks:sink.xyScope>


#block-icon(image("xyScope.svg"))

Stocke des paires X\/Y pour affichage.

== Syntaxe

- #raw("Block type: xyScope");

== Argument d'entrée

/ input ports: 2 port(s) d entrée déclare(s).

== Description

Stocke des paires X\/Y pour affichage.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs puits], 
  [Type], [#raw("xyScope");], 
  [Libellé], [XY Scope], 
)
  #strong[Description];

 Stocke des paires X\/Y pour affichage.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=50], 
  [Port\_2], [Signal numérique lu par le bloc.], [left], [x\=0, y\=110], 
)
 #strong[Sortie(s)];

 Ce bloc ne déclare aucune sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("XMin");], [], 
  [#raw("XMax");], [], 
  [#raw("YMin");], [], 
  [#raw("YMax");], [], 
  [#raw("width");], [220], 
  [#raw("height");], [160], 
  [#raw("ShowTickLabels");], [false], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("XMin");
- #raw("XMax");
- #raw("YMin");
- #raw("YMax");
- #raw("width");
- #raw("height");
- #raw("ShowTickLabels"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [xyScope], 
  [Famille], [Blocs puits], 
  [Taille graphique], [220 x 160], 
  [Phases], [INIT, AFTER\_STEP], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface xSeries et ySeries.
- AFTER\_STEP ajoute l entrée 1 a xSeries et l entrée 2 a ySeries; les entrées absentes ajoutent NaN.
- Le bloc n a pas de sortie. #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/xyScope.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Scope>)[Scope];, #nlink(<nflow_blocks:sink.xyzScope>)[xyzScope];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
