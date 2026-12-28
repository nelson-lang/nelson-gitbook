#import "../nelson_help.typ": *

= RepeatingSequenceStair <nflow_blocks:source.RepeatingSequenceStair>


#block-icon(image("RepeatingSequenceStair.svg"))

Escalier périodique : une entrée de OutValues par échantillon, en boucle.

== Syntaxe

- #raw("Type de bloc : RepeatingSequenceStair");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Escalier périodique : une entrée de OutValues par échantillon, en boucle.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Source], 
  [Type], [#raw("RepeatingSequenceStair");], 
  [Libellé], [Repeating Séquence Stair], 
)
  #strong[Description];

 Une source en escalier périodique sans entrée. Émet une valeur du vecteur #raw("OutValues"); par échantillon, chacune maintenue un pas, et reboucle depuis le début une fois la fin atteinte. Un vecteur vide sort 0 ; une seule valeur agit comme une constante.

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
  [#raw("OutValues");], [\[0 1 2 3 2 1\]], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [RepeatingSequenceStair], 
  [Famille], [Source], 
  [Taille rendue], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [État interne ou historique], [oui], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- OUTPUT : out \= OutValues\[index\]. UPDATE : index \= (index + 1) mod N. #strong[Équation ou règle];

 #latex("y_k = \\text{OutValues}[k \\bmod N]"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/RepeatingSequenceStair.cpp", title: "Runtime")


== Exemple

Répéter la séquence 10, 20, 30.

``````matlab
d.blocks={ struct('id','r','type','RepeatingSequenceStair','inputs',0,'outputs',1,'params',struct('OutValues',[10 20 30])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:source.RepeatingSequenceInterpolated>)[RepeatingSequenceInterpolated];, #nlink(<nflow_blocks:source.CounterLimited>)[CounterLimited];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
