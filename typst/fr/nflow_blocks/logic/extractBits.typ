#import "../nelson_help.typ": *

= ExtractBits <nflow_blocks:logic.ExtractBits>


#block-icon(image("ExtractBits.svg"))

Extrait NumBitsToExtract bits à partir de StartBit, alignés à droite.

== Syntaxe

- #raw("Type de bloc : ExtractBits");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Extrait NumBitsToExtract bits à partir de StartBit, alignés à droite.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Logique \/ Opérations sur les bits], 
  [Type], [#raw("ExtractBits");], 
  [Libellé], [Extract Bits], 
)
  #strong[Description];

 Extrait un champ contigu de #raw("NumBitsToExtract"); bits à partir du bit #raw("StartBit"); (base 0, LSB) de l'entrée entière et l'aligne à droite dans la sortie. Les valeurs sont réinterprétées comme entiers non signes sur #raw("NumBits"); bits. Élément par élément.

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
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=90, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("StartBit");], [0], 
  [#raw("NumBitsToExtract");], [8], 
  [#raw("NumBits");], [32], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [ExtractBits], 
  [Famille], [Logique \/ Opérations sur les bits], 
  [Taille rendue], [90 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= (x \>\> StartBit) & ((1 \<\< NumBitsToExtract) - 1). #strong[Équation ou règle];

 #latex("y = (u \\gg \\text{StartBit}) \\,\\&\\, (2^{\\text{NumBitsToExtract}}-1)"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/ExtractBits.cpp", title: "Runtime")


== Exemple

Extraire le quartet haut de 180 (10110100) à partir du bit 4 : 1011 \= 11.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',180)), struct('id','e','type','ExtractBits','inputs',1,'outputs',1,'params',struct('StartBit',4,'NumBitsToExtract',4,'NumBits',8)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','e','fromIndex',0,'toIndex',0), struct('from','e','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:logic.BitwiseOperator>)[BitwiseOperator];, #nlink(<nflow_blocks:logic.ArithShift>)[ArithShift];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
