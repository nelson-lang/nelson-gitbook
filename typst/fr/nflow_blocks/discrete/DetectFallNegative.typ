#import "../nelson_help.typ": *

= DetectFallNegative <nflow_blocks:discrete.DetectFallNegative>


#block-icon(image("DetectFallNegative.svg"))

Sort 1 au pas ou l entrée passe de \>\= 0 a \< 0.

== Syntaxe

- #raw("Type de bloc : DetectFallNegative");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort 1 au pas ou l entrée passe de \>\= 0 a \< 0.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Discret], 
  [Type], [#raw("DetectFallNegative");], 
  [Libellé], [Falling Edge], 
)
  #strong[Description];

 Détecte un front descendant : sort 1 au pas ou l'entrée passe de non négative a strictement négative (#raw("prev >= 0 && u < 0");), sinon 0. #raw("InitialCondition"); initialise la valeur précédente. Avec état ; élément par élément.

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
  [Type de bloc], [DetectFallNegative], 
  [Famille], [Discret], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= (prev \>\= 0 && u \< 0) ? 1 : 0. UPDATE : prev \= u. #strong[Équation ou règle];

 #latex("y_k = [\\,u_{k-1} \\ge 0 \\wedge u_k < 0\\,]"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DetectFallNegative.cpp", title: "Runtime")


== Exemple

Une rampe descendante amorcée au-dessus de 0 produit un front descendant au passage par zéro.

``````matlab
d.blocks={ struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',-1)), struct('id','ic','type','InitialCondition','inputs',1,'outputs',1,'params',struct('InitialValue',1)), struct('id','fe','type','DetectFallNegative','inputs',1,'outputs',1,'params',struct('InitialCondition',1)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','ic','fromIndex',0,'toIndex',0), struct('from','ic','to','fe','fromIndex',0,'toIndex',0), struct('from','fe','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:discrete.DetectRisePositive>)[DetectRisePositive];, #nlink(<nflow_blocks:discrete.DetectChange>)[DetectChange];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
