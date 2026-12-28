#import "../nelson_help.typ": *

= HitCross <nflow_blocks:nonlinear.HitCross>


#block-icon(image("HitCross.svg"))

Sort 1 au pas ou l entrée franchit HitCrossingOffset.

== Syntaxe

- #raw("Type de bloc : HitCross");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort 1 au pas ou l entrée franchit HitCrossingOffset.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Non linéaire], 
  [Type], [#raw("HitCross");], 
  [Libellé], [Hit Crossing], 
)
  #strong[Description];

 Détecte quand l'entrée scalaire atteint #raw("HitCrossingOffset"); dans la direction configurée et sort 1 au pas ou le franchissement se produit, sinon 0. #raw("HitCrossingDirection"); vaut "rising", "falling" ou "either". Avec état : l'entrée précédente (relative à l'offset) est mémorisée pour détecter un chevauchement, et le premier pas est amorce pour ne jamais declencher a tort.

 Comme l'entrée est lue en phase OUTPUT, pilotez ce bloc depuis une source plutôt qu'à travers un bloc ALGEBRAIC transparent (dont la sortie serait en retard d'un pas).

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
  [#raw("HitCrossingOffset");], [0], 
  [#raw("HitCrossingDirection");], [either], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [HitCross], 
  [Famille], [Non linéaire], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= franchissement(prev - offset, u - offset, direction) ? 1 : 0. UPDATE : prev \= u. #strong[Équation ou règle];

 #latex("y_k = [\\,(u_{k-1}-\\text{off})\\,\\text{and}\\,(u_k-\\text{off})\\ \\text{straddle } 0\\,]"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/HitCross.cpp", title: "Runtime")


== Exemple

Détecter un franchissement montant de 0.5 par une source échelon.

``````matlab
d.blocks={ struct('id','s','type','Step','inputs',0,'outputs',1,'params',struct('Time',0.45)), struct('id','hc','type','HitCross','inputs',1,'outputs',1,'params',struct('HitCrossingOffset',0.5,'HitCrossingDirection','rising')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','hc','fromIndex',0,'toIndex',0), struct('from','hc','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:discrete.DetectChange>)[DetectChange];, #nlink(<nflow_blocks:logic.IntervalTest>)[IntervalTest];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
