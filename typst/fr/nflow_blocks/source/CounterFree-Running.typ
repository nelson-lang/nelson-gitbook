#import "../nelson_help.typ": *

= CounterFree-Running <nflow_blocks:source.CounterFree-Running>


#block-icon(image("CounterFree-Running.svg"))

Compteur incremental libre, replie modulo 2^NumBits.

== Syntaxe

- #raw("Type de bloc : CounterFree-Running");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Compteur incremental libre, replie modulo 2^NumBits.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Source], 
  [Type], [#raw("CounterFree-Running");], 
  [Libellé], [Counter Free-Running], 
)
  #strong[Description];

 Un compteur incremental libre sans entrée. Démarre a 0 et s'incrémente de 1 à chaque pas d'échantillonnage, repliant a 0 après 2^#raw("NumBits"); - 1 (arithmétique modulo non signée). Le compte courant est émis avant l'incrément du pas, donc le premier échantillon vaut 0.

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
  [#raw("NumBits");], [16], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [CounterFree-Running], 
  [Famille], [Source], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= count. UPDATE : count \= (count + 1) mod 2^NumBits. #strong[Équation ou règle];

 #latex("y_k = k \\bmod 2^{\\text{NumBits}}"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/CounterFree-Running.cpp", title: "Runtime")


== Exemple

Un compteur 2 bits parcourt 0,1,2,3,0,1,...

``````matlab
d.blocks={ struct('id','c','type','CounterFree-Running','inputs',0,'outputs',1,'params',struct('NumBits',2)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:source.CounterLimited>)[CounterLimited];, #nlink(<nflow_blocks:source.RepeatingSequenceStair>)[RepeatingSequenceStair];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
