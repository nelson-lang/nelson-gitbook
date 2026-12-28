#import "../nelson_help.typ": *

= Polyval <nflow_blocks:math.Polyval>


#block-icon(image("Polyval.svg"))

Évalue un polynôme de Coefficients constants (puissance la plus haute d abord).

== Syntaxe

- #raw("Type de bloc : Polyval");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Évalue un polynôme de Coefficients constants (puissance la plus haute d abord).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Opérations mathématiques], 
  [Type], [#raw("Polyval");], 
  [Libellé], [Polynomial], 
)
  #strong[Description];

 Évalue un polynôme de #raw("Coefficients"); constants (puissance la plus haute d'abord, ordre polyval) a l'entrée par la méthode de Horner. Pour Coefficients \= \[a b c\], out \= a\*u^2 + b\*u + c. Retour algébrique pur, élément par élément ; la forme de Horner est déroulée sur les coefficients statiques dans le code génère.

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
  [#raw("Coefficients");], [\[1 0 0\]], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Polyval], 
  [Famille], [Opérations mathématiques], 
  [Taille rendue], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : évaluation de Horner acc \= c\[0\] ; acc \= acc\*u + c\[k\] pour k \= 1..n-1. #strong[Équation ou règle];

 #latex("y = \\sum_{k=0}^{n-1} c_k\\, u^{\\,n-1-k}"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Polyval.cpp", title: "Runtime")


== Exemple

Coefficients \[1 -2 3\] en u \= 2 : 1\*4 - 2\*2 + 3 \= 3.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','g','type','Polyval','inputs',1,'outputs',1,'params',struct('Coefficients',[1 -2 3])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','g','fromIndex',0,'toIndex',0), struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:math.Gain>)[Gain];, #nlink(<nflow_blocks:math.Math>)[Math];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
