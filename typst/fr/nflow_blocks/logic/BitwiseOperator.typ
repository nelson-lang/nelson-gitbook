#import "../nelson_help.typ": *

= BitwiseOperator <nflow_blocks:logic.BitwiseOperator>


#block-icon(image("BitwiseOperator.svg"))

AND\/OR\/XOR\/NAND\/NOR\/NOT bit-a-bit de l entrée avec un BitMask constant.

== Syntaxe

- #raw("Type de bloc : BitwiseOperator");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

AND\/OR\/XOR\/NAND\/NOR\/NOT bit-a-bit de l entrée avec un BitMask constant.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Logique \/ Opérations sur les bits], 
  [Type], [#raw("BitwiseOperator");], 
  [Libellé], [Bitwise Operator], 
)
  #strong[Description];

 Réinterprète l'entrée (entière) comme un entier non signe sur #raw("NumBits"); bits et applique l'#raw("Operation"); bit-a-bit choisie avec le #raw("BitMask"); constant. NOT ignore le masque. Le résultat est re-masque sur #raw("NumBits"); bits et renvoye en double. Élément par élément.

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
  [#raw("Operation");], [AND], 
  [#raw("BitMask");], [0], 
  [#raw("NumBits");], [32], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [BitwiseOperator], 
  [Famille], [Logique \/ Opérations sur les bits], 
  [Taille rendue], [90 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : x \= (uint)round(u) & fullmask ; out \= op(x, BitMask) & fullmask, avec fullmask \= 2^NumBits - 1. #strong[Équation ou règle];

 #latex("y = (u \\star \\text{BitMask}) \\,\\&\\, (2^{\\text{NumBits}}-1)"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/BitwiseOperator.cpp", title: "Runtime")


== Exemple

ET de 12 (1100) avec le masque 10 (1010) sur 8 bits donne 8 (1000).

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',12)), struct('id','b','type','BitwiseOperator','inputs',1,'outputs',1,'params',struct('Operation','AND','BitMask',10,'NumBits',8)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','b','fromIndex',0,'toIndex',0), struct('from','b','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:logic.BitSet>)[BitSet];, #nlink(<nflow_blocks:logic.BitClear>)[BitClear];, #nlink(<nflow_blocks:logic.ExtractBits>)[ExtractBits];, #nlink(<nflow_blocks:logic.ArithShift>)[ArithShift];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
