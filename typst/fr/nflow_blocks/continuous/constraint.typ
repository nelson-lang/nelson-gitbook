#import "../nelson_help.typ": *

= constraint <nflow_blocks:continuous.constraint>


#block-icon(image("constraint.svg"))

État algébrique (différentiel-algébrique) résolu par le solveur DAE.

== Syntaxe

- #raw("Type de bloc : constraint");

== Argument d'entrée

/ ports d'entrée: 1 port d entrée : le résidu de contrainte g.

== Argument de sortie

/ ports de sortie: 1 port de sortie : l état algébrique z.

== Description

État algébrique (différentiel-algébrique) résolu par le solveur DAE.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("constraint");], 
  [Étiquette], [Constraint], 
)
  #strong[Description];

 Le bloc Constraint introduit un état #strong[algebrique]; #strong[z]; (sa sortie). Il n a pas de dérivée propre ; le solveur DAE ajusté #strong[z]; pour annuler le signal d entrée #strong[g];. Cablez le diagramme pour que l entrée calcule le résidu de contrainte #strong[g(z, x) \= 0]; (typiquement en utilisant la sortie z du bloc), et le solveur maintient le système sur cette variété.

 Ce bloc n a de sens que sous le solveur différentiel-algébrique : mettez le #raw("solver"); du modèle a #raw("dae");. Sous un autre solveur, ou en code C \/ Rust génère, il est rejeté avec un message clair (pas de lowering explicite pour un système différentiel-algébrique).

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Le résidu de contrainte g, annulé par le solveur.], [gauche], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [L état algébrique z déterminé par le solveur.], [droite], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("InitialCondition");], [0], 
)
 La condition initiale n est qu une estimation de départ pour z ; le solveur la raffine vers une valeur cohérente avec IDACalcIC.

 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [constraint], 
  [Famille], [Blocs continus], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, DERIVATIVE], 
  [État interne ou historique], [un état algébrique (masse-0)], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Équation ou règle];

 #latex("0 = g(z, x),\\qquad y = z"); #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/constraint.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.Integrator>)[Integrator];, #nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
