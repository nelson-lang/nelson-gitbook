#import "../nelson_help.typ": *

= RepeatingSequenceInterpolated <nflow_blocks:source.RepeatingSequenceInterpolated>


#block-icon(image("RepeatingSequenceInterpolated.svg"))

Source périodique linéaire par morceaux interpolant une table (TimeValues, OutValues).

== Syntaxe

- #raw("Type de bloc : RepeatingSequenceInterpolated");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Source périodique linéaire par morceaux interpolant une table (TimeValues, OutValues).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Source], 
  [Type], [#raw("RepeatingSequenceInterpolated");], 
  [Libellé], [Repeating Séquence Interpolated], 
)
  #strong[Description];

 Une source périodique linéaire par morceaux sans entrée. La table #raw("TimeValues");\/#raw("OutValues"); définit une période (période \= dernier TimeValues) ; la sortie interpole linéairement la table a t ramène dans \[0, période) et reboucle. Sans état (fonction pure du temps).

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
  [#raw("TimeValues");], [\[0 1 2\]], 
  [#raw("OutValues");], [\[0 2 0\]], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [RepeatingSequenceInterpolated], 
  [Famille], [Source], 
  [Taille rendue], [80 x 80], 
  [Phases], [OUTPUT], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : tm \= mod(t, période) ; out \= interpolation linéaire de OutValues sur TimeValues en tm. #strong[Équation ou règle];

 #latex("y(t) = \\text{interp}\\big(\\text{TimeValues}, \\text{OutValues}, t \\bmod T\\big)"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/RepeatingSequenceInterpolated.cpp", title: "Runtime")


== Exemple

Une onde triangulaire de période 1 s de \[0 0.5 1\] -\> \[0 1 0\].

``````matlab
d.blocks={ struct('id','r','type','RepeatingSequenceInterpolated','inputs',0,'outputs',1,'params',struct('TimeValues',[0 0.5 1],'OutValues',[0 1 0])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:source.RepeatingSequenceStair>)[RepeatingSequenceStair];, #nlink(<nflow_blocks:source.SignalGenerator>)[SignalGenerator];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
