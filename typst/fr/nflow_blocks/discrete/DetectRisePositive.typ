#import "../nelson_help.typ": *

= DetectRisePositive <nflow_blocks:discrete.DetectRisePositive>


#block-icon(image("DetectRisePositive.svg"))

Sort 1 au pas ou l entrée passe de \<\= 0 a \> 0.

== Syntaxe

- #raw("Type de bloc : DetectRisePositive");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort 1 au pas ou l entrée passe de \<\= 0 a \> 0.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Discret], 
  [Type], [#raw("DetectRisePositive");], 
  [Libellé], [Rising Edge], 
)
  #strong[Description];

 Détecte un front montant : sort 1 au pas ou l'entrée passe de non positive a strictement positive (#raw("prev <= 0 && u > 0");), sinon 0. #raw("InitialCondition"); initialise la valeur précédente. Avec état ; élément par élément.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("InitialCondition");], [0], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DetectRisePositive], 
  [Famille], [Discret], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= (prev \<\= 0 && u \> 0) ? 1 : 0. UPDATE : prev \= u. #strong[Équation ou règle];

 #latex("y_k = [\\,u_{k-1} \\le 0 \\wedge u_k > 0\\,]"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DetectRisePositive.cpp", title: "Runtime")


== Exemple

Piloter un échelon (0 puis 1) et capturer l'unique front montant.

``````matlab
d.blocks={ struct('id','s','type','Step','inputs',0,'outputs',1,'params',struct('Time',0.45)), struct('id','re','type','DetectRisePositive','inputs',1,'outputs',1,'params',struct('InitialCondition',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','re','fromIndex',0,'toIndex',0), struct('from','re','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:discrete.DetectFallNegative>)[DetectFallNegative];, #nlink(<nflow_blocks:discrete.DetectChange>)[DetectChange];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
