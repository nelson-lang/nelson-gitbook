#import "../nelson_help.typ": *

= IntervalTest <nflow_blocks:logic.IntervalTest>


#block-icon(image("IntervalTest.svg"))

Sort 1 quand l entrée est dans \[LowerLimit, UpperLimit\], sinon 0.

== Syntaxe

- #raw("Type de bloc : IntervalTest");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort 1 quand l entrée est dans \[LowerLimit, UpperLimit\], sinon 0.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Logique \/ Opérations sur les bits], 
  [Type], [#raw("IntervalTest");], 
  [Libellé], [Interval Test], 
)
  #strong[Description];

 Teste si l'entrée #raw("u"); se trouve dans un intervalle statique. Les bornes #raw("LowerLimit"); et #raw("UpperLimit"); sont des paramètres ; #raw("IntervalClosedLeft"); et #raw("IntervalClosedRight"); choisissent si chaque borne est incluse (#raw(">=");\/#raw("<=");) ou exclue (#raw(">");\/#raw("<");). Le test est appliqué élément par élément sur une entrée vectorielle.

 Retour algébrique pur (sans état) : la sortie ne dépend que de l'entrée courante.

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
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=100, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("LowerLimit");], [0], 
  [#raw("UpperLimit");], [1], 
  [#raw("IntervalClosedLeft");], [1], 
  [#raw("IntervalClosedRight");], [1], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [IntervalTest], 
  [Famille], [Logique \/ Opérations sur les bits], 
  [Taille rendue], [100 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= (u \>\= LowerLimit) && (u \<\= UpperLimit) ? 1 : 0, avec comparaisons strictes si la borne est ouverte. #strong[Équation ou règle];

 #latex("y = \\begin{cases} 1 & \\text{lo} \\le u \\le \\text{up} \\\\ 0 & \\text{otherwise} \\end{cases}"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/IntervalTest.cpp", title: "Runtime")


== Exemple

Tester une constante contre \[0, 1\] et afficher le résultat.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',0.5)), struct('id','it','type','IntervalTest','inputs',1,'outputs',1,'params',struct('LowerLimit',0,'UpperLimit',1)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','it','fromIndex',0,'toIndex',0), struct('from','it','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:logic.IntervalTestDynamic>)[IntervalTestDynamic];, #nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
