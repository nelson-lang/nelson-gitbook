#import "../nelson_help.typ": *

= ToFile <nflow_blocks:sink.ToFile>


#block-icon(image("ToFile.svg"))

Représente un recepteur de sortie fichier.

== Syntaxe

- #raw("Block type: ToFile");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Description

Représente un recepteur de sortie fichier.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs puits], 
  [Type], [#raw("ToFile");], 
  [Libellé], [Output File], 
)
  #strong[Description];

 Représente un recepteur de sortie fichier.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 Ce bloc ne déclare aucune sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("FileName");], [output.csv], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("FileName"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [ToFile], 
  [Famille], [Blocs puits], 
  [Taille graphique], [80 x 80], 
  [Phases], [none], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT : tronque le fichier CSV (paramètre FileName) et écrit l en-tête "t,\<id\>" (une colonne par élément pour un signal vectoriel).
- AFTER\_STEP : ajoute une ligne par échantillon (temps puis valeurs) ; le fichier est ouvert et ferme à chaque phase, une exécution annulée garde les lignes déjà écrites.
- Le code génère ne fait aucune E\/S fichier : le bloc devient une colonne de sortie du CSV du programme génère (étiquetée avec l identifiant du bloc). #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/ToFile.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Scope>)[Scope];, #nlink(<nflow_blocks:sink.Display>)[Display];, #nlink(<nflow_blocks:source.FromFile>)[FromFile];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
