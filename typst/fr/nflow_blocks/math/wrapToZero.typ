#import "../nelson_help.typ": *

= WrapToZero <nflow_blocks:math.WrapToZero>


#block-icon(image("WrapToZero.svg"))

Sort 0 quand l entrée atteint Threshold, sinon la transmet telle quelle.

== Syntaxe

- #raw("Type de bloc : WrapToZero");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort 0 quand l entrée atteint Threshold, sinon la transmet telle quelle.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Opérations mathématiques], 
  [Type], [#raw("WrapToZero");], 
  [Libellé], [Wrap To Zero], 
)
  #strong[Description];

 Sort 0 quand l'entrée atteint ou dépasse #raw("Threshold");, sinon transmet l'entrée inchangée (Wrap To Zéro). Retour algébrique pur, élément par élément.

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
  [#raw("Threshold");], [255], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [WrapToZero], 
  [Famille], [Opérations mathématiques], 
  [Taille rendue], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= (u \>\= Threshold) ? 0 : u. #strong[Équation ou règle];

 #latex("y = \\begin{cases} 0 & u \\ge \\text{Threshold} \\\\ u & \\text{otherwise} \\end{cases}"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/WrapToZero.cpp", title: "Runtime")


== Exemple

Avec Threshold \= 5 : l'entrée 7 est ramenée a 0, l'entrée 3 passe.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',7)), struct('id','g','type','WrapToZero','inputs',1,'outputs',1,'params',struct('Threshold',5)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','g','fromIndex',0,'toIndex',0), struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
