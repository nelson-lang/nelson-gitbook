#import "../nelson_help.typ": *

= CoulombicandViscousFriction <nflow_blocks:nonlinear.CoulombicandViscousFriction>


#block-icon(image("CoulombicandViscousFriction.svg"))

Friction statique : terme visqueux Gain\*u plus terme de Coulomb signe Offset\*sign(u).

== Syntaxe

- #raw("Type de bloc : CoulombicandViscousFriction");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Friction statique : terme visqueux Gain\*u plus terme de Coulomb signe Offset\*sign(u).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Non linéaire], 
  [Type], [#raw("CoulombicandViscousFriction");], 
  [Libellé], [Coulomb & Viscous Friction], 
)
  #strong[Description];

 Modélise une caractéristique de friction statique combinant un terme visqueux proportionnel à l'entrée (#raw("Gain");) et un terme de Coulomb de magnitude fixe (#raw("Offset");) opposant le sens du mouvement : #raw("y = Gain*u + Offset*sign(u)");. Comme #raw("sign(0) = 0");, la sortie vaut exactement 0 au repos. Deux segments parallèles avec un saut de 2\*Offset à l'origine. Scalaire ou vecteur (élément par élément).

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
  [#raw("Gain");], [1], 
  [#raw("Offset");], [1], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [CoulombicandViscousFriction], 
  [Famille], [Non linéaire], 
  [Taille rendue], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : y \= Gain\*u + Offset\*sign(u), élément par élément sur la largeur d'entrée. #strong[Équation ou règle];

 #latex("y = \\text{Gain}\\cdot u + \\text{Offset}\\cdot \\operatorname{sign}(u)"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/CoulombicandViscousFriction.cpp", title: "Runtime")


== Exemple

Gain \= 2, Offset \= 3 : entrée 2 -\> 7, entrée -2 -\> -7, entrée 0 -\> 0.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','f','type','CoulombicandViscousFriction','inputs',1,'outputs',1,'params',struct('Gain',2,'Offset',3)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','f','fromIndex',0,'toIndex',0), struct('from','f','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];, #nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
