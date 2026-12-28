#import "../nelson_help.typ": *

= DetectChange <nflow_blocks:discrete.DetectChange>


#block-icon(image("DetectChange.svg"))

Sort 1 à tout pas ou l entrée diffère du pas précédent.

== Syntaxe

- #raw("Type de bloc : DetectChange");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort 1 à tout pas ou l entrée diffère du pas précédent.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Discret], 
  [Type], [#raw("DetectChange");], 
  [Libellé], [Detect Change], 
)
  #strong[Description];

 Sort 1 à tout pas dont l'entrée diffère de sa valeur au pas précédent, sinon 0. #raw("InitialCondition"); initialise la valeur "avant" le premier pas. Avec état (l'entrée précédente est mémorisée) ; élément par élément sur une entrée vectorielle.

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
  [Type de bloc], [DetectChange], 
  [Famille], [Discret], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= (u !\= prev) ? 1 : 0. UPDATE : prev \= u. #strong[Équation ou règle];

 #latex("y_k = [\\,u_k \\neq u_{k-1}\\,]"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DetectChange.cpp", title: "Runtime")


== Exemple

Détecter qu'une rampe change à chaque pas (1 après le premier échantillon).

``````matlab
d.blocks={ struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','dc','type','DetectChange','inputs',1,'outputs',1,'params',struct('InitialCondition',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','dc','fromIndex',0,'toIndex',0), struct('from','dc','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:discrete.DetectIncrease>)[DetectIncrease];, #nlink(<nflow_blocks:discrete.DetectDecrease>)[DetectDecrease];, #nlink(<nflow_blocks:discrete.DetectRisePositive>)[DetectRisePositive];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
