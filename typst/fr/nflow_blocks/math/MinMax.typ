#import "../nelson_help.typ": *

= MinMax <nflow_blocks:math.MinMax>


#block-icon(image("MinMax.svg"))

Minimum ou maximum des entrées, ou des éléments d'une entrée.

== Syntaxe

- #raw("Type de bloc : MinMax");

== Argument d'entrée

/ ports d'entrée: Inputs port(s) d entrée (1 par défaut).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Minimum ou maximum des entrées, ou des éléments d'une entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("MinMax");], 
  [Libellé], [MinMax], 
)
  #strong[Description];

 #raw("Function"); choisit #raw("min"); ou #raw("max");. #raw("Inputs"); donne le nombre de ports d'entrée. Avec une seule entrée, le bloc donne le minimum ou le maximum des éléments de cette entrée (un scalaire). Avec deux entrées ou plus, il travaille élément par élément, avec expansion des scalaires : chaque élément de sortie est le minimum ou le maximum des éléments correspondants des entrées.

 Les signaux entiers, int64 et uint64 compris, sont comparés exactement.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1 ... Port\_N], [Signaux numériques lus par le bloc (N \= Inputs).], [gauche], [répartis régulièrement], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Minimum ou maximum.], [droite], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Function");], [min], 
  [#raw("Inputs");], [1], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [MinMax], 
  [Famille], [Blocs mathématiques], 
  [Taille rendue], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [double, single et types entiers], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : une entrée, réduit ses éléments par min ou max ; plusieurs entrées, les combine élément par élément. #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/MinMax.cpp", title: "Runtime")


== Exemple

Maximum de deux constantes, et minimum des éléments d'un vecteur.

``````matlab
d.blocks={ struct('id','a','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',-3)), struct('id','m','type','MinMax','inputs',2,'outputs',1,'params',struct('Function','max','Inputs','2')), struct('id','v','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[4 -1 7])), struct('id','r','type','MinMax','inputs',1,'outputs',1,'params',struct('Function','min','Inputs','1')), struct('id','w1','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_max','SaveFormat','Array')), struct('id','w2','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_min','SaveFormat','Array')) };
d.connections={ struct('from','a','to','m','fromIndex',0,'toIndex',0), struct('from','b','to','m','fromIndex',0,'toIndex',1), struct('from','v','to','r','fromIndex',0,'toIndex',0), struct('from','m','to','w1','fromIndex',0,'toIndex',0), struct('from','r','to','w2','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:math.Sum>)[Sum];, #nlink(<nflow_blocks:math.Product>)[Product];, #nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [remplace les anciens blocs minimum et maximum (voir block\_names) ; paramètres Function et Inputs, réduction sur les éléments d'une entrée],
)

// Auteur: Allan CORNET
