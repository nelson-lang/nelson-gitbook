#import "../nelson_help.typ": *

= DataStoreWrite <nflow_blocks:utility.DataStoreWrite>


#block-icon(image("DataStoreWrite.svg"))

Écrit son entrée dans la mémoire de données nommée.

== Syntaxe

- #raw("Type de bloc : DataStoreWrite");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: Aucun port de sortie (ce bloc n en a aucun).

== Description

Écrit son entrée dans la mémoire de données nommée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Utilitaires], 
  [Type], [#raw("DataStoreWrite");], 
  [Libellé], [Data Store Write], 
)
  #strong[Description];

 Écrit la valeur d'entrée dans la mémoire #raw("DataStoreName"); : le #raw("DataStoreMemory"); de ce nom le plus proche, dans le niveau du bloc ou dans un niveau au-dessus. L'absence de mémoire est une erreur (#raw("dataStoreNotFound");). L'entrée remplace toute la mémoire et doit avoir sa largeur ; une autre largeur est une erreur à l'initialisation (#raw("dataStoreWidth");).

 Toutes les écritures de la mémoire s'exécutent avant toutes ses lectures dans le même pas : un #raw("DataStoreRead"); renvoie la valeur écrite dans ce pas. Une entrée, aucune sortie.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=30], 
)
 Ce bloc n'a aucun port de sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("DataStoreName");], [A], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DataStoreWrite], 
  [Famille], [Utilitaires], 
  [Taille rendue], [70 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT : vérifie la largeur de l'entrée par rapport à la mémoire.
- ALGEBRAIC : store\[mémoire\] \= u, avant toutes les lectures de cette mémoire. #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust (écrit le champ d'état de sa mémoire).

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/dataStore.cpp", title: "Runtime")


== Exemple

Voir l'exemple DataStoreMemory, qui cable une rampe à travers un Write.

``````matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
``````


== Voir aussi

#nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory];, #nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [mémoire la plus proche en remontant la hiérarchie, l'absence de mémoire et une largeur différente sont des erreurs, mémoires vectorielles],
)

// Auteur: Allan CORNET
