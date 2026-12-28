#import "../nelson_help.typ": *

= DataStoreRead <nflow_blocks:utility.DataStoreRead>


#block-icon(image("DataStoreRead.svg"))

Sort la valeur de la mémoire de données nommée.

== Syntaxe

- #raw("Type de bloc : DataStoreRead");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort la valeur de la mémoire de données nommée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Utilitaires], 
  [Type], [#raw("DataStoreRead");], 
  [Libellé], [Data Store Read], 
)
  #strong[Description];

 Sort la valeur courante de la mémoire #raw("DataStoreName"); : le #raw("DataStoreMemory"); de ce nom le plus proche, dans le niveau du bloc ou dans un niveau au-dessus. L'absence de mémoire est une erreur (#raw("dataStoreNotFound");). La sortie a la largeur de la mémoire (scalaire ou vecteur).

 Toutes les écritures de la mémoire s'exécutent avant toutes ses lectures dans le même pas : la lecture renvoie la valeur écrite dans ce pas. Aucune entrée, une sortie.

 #strong[Ports];

 Ce bloc n'a aucun port d'entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=70, y\=30], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("DataStoreName");], [A], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DataStoreRead], 
  [Famille], [Utilitaires], 
  [Taille rendue], [70 x 60], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= store\[mémoire\], après toutes les écritures de cette mémoire. #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust (lit le champ d'état de sa mémoire).

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/dataStore.cpp", title: "Runtime")


== Exemple

Voir l'exemple DataStoreMemory, qui relit 'M' vers un scope.

``````matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
``````


== Voir aussi

#nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory];, #nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [mémoire la plus proche en remontant la hiérarchie, l'absence de mémoire est une erreur, mémoires vectorielles],
)

// Auteur: Allan CORNET
