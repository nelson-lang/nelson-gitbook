#import "../nelson_help.typ": *

= Lookup\_n-D <nflow_blocks:lookup.Lookup_n-D>


#block-icon(image("Lookup_n-D.svg"))

Table de consultation n-D : interpolation d'une table statique en une coordonnée par dimension.

== Syntaxe

- #raw("Type de bloc : Lookup_n-D");

== Argument d'entrée

/ ports d'entrée: NumberOfTableDimensions port(s) d entrée (2 par défaut).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Table de consultation n-D : interpolation d'une table statique en une coordonnée par dimension.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Tables de consultation], 
  [Type], [#raw("Lookup_n-D");], 
  [Libellé], [n-D Lookup Table], 
)
  #strong[Description];

 #raw("NumberOfTableDimensions"); donne le nombre N de dimensions de la table et le nombre de ports d'entrée : l'entrée k est la coordonnée selon la dimension k, cherchée dans #raw("BreakpointsForDimension");k. #raw("Table"); contient les valeurs de la table, rangées par colonnes.

 #raw("InterpMethod"); choisit Flat, Nearest, Linear point-slope, Linear Lagrange, Cubic spline ou Akima spline ; pour N supérieur à 1, les méthodes linéaires combinent les 2^N coins de la cellule (multilinéaire) et les splines sont séparables. #raw("ExtrapMethod"); choisit Clip, Linear, Cubic spline ou Akima spline. Avec une dimension, #raw("DiagnosticForOutOfRangeInput"); (None, Warning ou Error) signale une entrée hors des points de rupture. Le bloc travaille élément par élément, avec expansion des scalaires.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1 ... Port\_N], [Coordonnée selon la dimension k (N \= NumberOfTableDimensions).], [gauche], [répartis régulièrement], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Valeur interpolée de la table.], [droite], [x\=90, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("NumberOfTableDimensions");], [2], 
  [#raw("BreakpointsForDimension1");], [\[1 2 3\]], 
  [#raw("BreakpointsForDimension2");], [\[1 2 3\]], 
  [#raw("Table");], [\[4 5 6 5 7 8 6 8 10\]], 
  [#raw("InterpMethod");], [Linear point-slope], 
  [#raw("ExtrapMethod");], [Linear], 
  [#raw("DiagnosticForOutOfRangeInput");], [None], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Lookup\_n-D], 
  [Famille], [Tables de consultation], 
  [Taille rendue], [90 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : trouve la cellule de chaque coordonnée, puis interpole ou extrapole la table. #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/lookup/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/Lookup_n-D.cpp", title: "Runtime")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/LookupTable1D.cpp", title: "Runtime (1-D)")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/LookupTable2D.cpp", title: "Runtime (2-D)")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/LookupTableND.cpp", title: "Runtime (n-D)")


== Exemple

Table à une dimension : la valeur en 1,5, entre les points de rupture 1 et 2.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1.5)), struct('id','l','type','Lookup_n-D','inputs',1,'outputs',1,'params',struct('NumberOfTableDimensions',1,'BreakpointsForDimension1',[0 1 2 3 4],'Table',[0 1 4 9 16],'InterpMethod','Linear point-slope','ExtrapMethod','Linear')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','l','fromIndex',0,'toIndex',0), struct('from','l','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:lookup.LookupNDDirect>)[LookupNDDirect];, #nlink(<nflow_blocks:lookup.PreLookup>)[PreLookup];, #nlink(<nflow_blocks:lookup.Interpolation_n-D>)[Interpolation\_n-D];, #nlink(<nflow_blocks:lookup.LookupTableDynamic>)[LookupTableDynamic];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [remplace les anciens blocs de table 1-D, 2-D et n-D (voir block\_names) ; NumberOfTableDimensions choisit la dimension],
)

// Auteur: Allan CORNET
