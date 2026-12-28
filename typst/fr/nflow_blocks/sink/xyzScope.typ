#import "../nelson_help.typ": *

= xyzScope <nflow_blocks:sink.xyzScope>


#block-icon(image("xyzScope.svg"))

Stocke des échantillons X\/Y\/Z pour affichage 3D.

== Syntaxe

- #raw("Block type: xyzScope");

== Argument d'entrée

/ input ports: 3 port(s) d entrée déclare(s).

== Description

Stocke des échantillons X\/Y\/Z pour affichage 3D.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs puits], 
  [Type], [#raw("xyzScope");], 
  [Libellé], [XYZ Scope], 
)
  #strong[Description];

 Stocke des échantillons X\/Y\/Z pour affichage 3D.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=50], 
  [Port\_2], [Signal numérique lu par le bloc.], [left], [x\=0, y\=90], 
  [Port\_3], [Signal numérique lu par le bloc.], [left], [x\=0, y\=130], 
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
  [#raw("ZMin");], [], 
  [#raw("ZMax");], [], 
  [#raw("width");], [220], 
  [#raw("height");], [180], 
  [#raw("RotationX");], [30], 
  [#raw("RotationY");], [45], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("XMin");
- #raw("XMax");
- #raw("YMin");
- #raw("YMax");
- #raw("ZMin");
- #raw("ZMax");
- #raw("width");
- #raw("height");
- #raw("RotationX");
- #raw("RotationY"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [xyzScope], 
  [Famille], [Blocs puits], 
  [Taille graphique], [220 x 180], 
  [Phases], [INIT, AFTER\_STEP], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface xSeries, ySeries et zSeries.
- AFTER\_STEP ajoute les trois entrées; les entrées absentes ajoutent NaN.
- Le bloc n a pas de sortie. #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/xyzScope.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Scope>)[Scope];, #nlink(<nflow_blocks:sink.xyScope>)[xyScope];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
