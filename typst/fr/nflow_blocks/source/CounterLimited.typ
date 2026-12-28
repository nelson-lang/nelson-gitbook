#import "../nelson_help.typ": *

= CounterLimited <nflow_blocks:source.CounterLimited>


#block-icon(image("CounterLimited.svg"))

Compteur incremental qui revient à 0 dès qu il atteint UpperLimit.

== Syntaxe

- #raw("Type de bloc : CounterLimited");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Compteur incremental qui revient à 0 dès qu il atteint UpperLimit.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Source], 
  [Type], [#raw("CounterLimited");], 
  [Libellé], [Counter Limited], 
)
  #strong[Description];

 Un compteur incremental sans entrée qui se replie a un plafond configurable. Démarre a 0 et s'incrémente de 1 à chaque pas ; une fois #raw("UpperLimit"); atteint, il revient à 0 au pas suivant, donc la sortie balaie 0, 1, ..., UpperLimit, 0, ...

 #strong[Ports];

 Ce bloc n'a aucun port d'entrée.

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
  [#raw("UpperLimit");], [7], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [CounterLimited], 
  [Famille], [Source], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= count. UPDATE : count \= (count \>\= UpperLimit) ? 0 : count + 1. #strong[Équation ou règle];

 #latex("y_k = k \\bmod (\\text{UpperLimit}+1)"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/CounterLimited.cpp", title: "Runtime")


== Exemple

Un compteur limite à 3 parcourt 0,1,2,3,0,1,...

``````matlab
d.blocks={ struct('id','c','type','CounterLimited','inputs',0,'outputs',1,'params',struct('UpperLimit',3)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:source.CounterFree-Running>)[CounterFree-Running];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
