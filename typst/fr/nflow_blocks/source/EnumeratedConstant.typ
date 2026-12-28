#import "../nelson_help.typ": *

= EnumeratedConstant <nflow_blocks:source.EnumeratedConstant>


#block-icon(image("EnumeratedConstant.svg"))

Sort une valeur d énumération fixe (EnumClass la documente, Value est le nombre).

== Syntaxe

- #raw("Type de bloc : EnumeratedConstant");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort une valeur d énumération fixe (EnumClass la documente, Value est le nombre).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Source], 
  [Type], [#raw("EnumeratedConstant");], 
  [Libellé], [Enumerated Constant], 
)
  #strong[Description];

 Sort une valeur d'énumération fixe. #raw("EnumClass"); nomme l'énumération (documentation seulement) et #raw("Value"); est la valeur numérique sous-jacente du membre choisi. Se comporte comme une constante porteuse d'un sens énumère ; sortie scalaire.

 #strong[Ports];

 Ce bloc n'a aucun port d'entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=90, y\=25], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("EnumClass");], [], 
  [#raw("Value");], [0], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [EnumeratedConstant], 
  [Famille], [Source], 
  [Taille rendue], [90 x 50], 
  [Phases], [OUTPUT], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= Value (constante, a chaque pas). #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/EnumeratedConstant.cpp", title: "Runtime")


== Exemple

EnumClass 'Color', Value 7 sort 7 à chaque pas.

``````matlab
d.blocks={ struct('id','e','type','EnumeratedConstant','inputs',0,'outputs',1,'params',struct('EnumClass','Color','Value',7)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','e','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:source.Constant>)[Constant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
