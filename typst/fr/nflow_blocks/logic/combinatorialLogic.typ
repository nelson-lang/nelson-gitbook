#import "../nelson_help.typ": *

= CombinatorialLogic <nflow_blocks:logic.CombinatorialLogic>


#block-icon(image("CombinatorialLogic.svg"))

Recherche par table de vérité : un vecteur d entrée de N bits indexe une TruthTable de 2^N entrées.

== Syntaxe

- #raw("Type de bloc : CombinatorialLogic");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Recherche par table de vérité : un vecteur d entrée de N bits indexe une TruthTable de 2^N entrées.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Logique \/ Opérations sur les bits], 
  [Type], [#raw("CombinatorialLogic");], 
  [Libellé], [Combinatorial Logic], 
)
  #strong[Description];

 L'unique entrée est un vecteur de N éléments booléens qui forme un index binaire (l'élément 0 est le bit de poids fort) ; la sortie est #raw("TruthTable[index]");, ou #raw("TruthTable"); est une colonne de 2^N valeurs. Les entrées non nulles comptent pour 1. Le bloc est enregistré "vector-aware" (il accepte une entrée vectorielle et produit une sortie scalaire).

 Exécution native seulement : la lecture de ligne a entrée vectorielle n'est pas encore générée en code. Un index hors plage ou une table vide donne 0.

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
  [#raw("TruthTable");], [\[0 1 1 0\]], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [CombinatorialLogic], 
  [Famille], [Logique \/ Opérations sur les bits], 
  [Taille rendue], [90 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : index \= somme sur les bits (u\[i\] !\= 0) \* 2^(N-1-i) ; out \= TruthTable\[index\]. #strong[Équation ou règle];

 #latex("y = \\text{TruthTable}\\big[\\textstyle\\sum_i u_i\\,2^{N-1-i}\\big]"); #strong[Capacités étendues];

 Exécution native seulement (ce bloc n'est pas généré en code).

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/CombinatorialLogic.cpp", title: "Runtime")


== Exemple

Une table de vérité XOR a 2 entrées \[0 1 1 0\] appliquée au vecteur \[1 0\] donne 1.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[1 0])), struct('id','cl','type','CombinatorialLogic','inputs',1,'outputs',1,'params',struct('TruthTable',[0 1 1 0])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','cl','fromIndex',0,'toIndex',0), struct('from','cl','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:logic.BitwiseOperator>)[BitwiseOperator];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
