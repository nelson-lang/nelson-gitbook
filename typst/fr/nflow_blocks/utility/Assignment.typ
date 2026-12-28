#import "../nelson_help.typ": *

= Assignment <nflow_blocks:utility.Assignment>


#block-icon(image("Assignment.svg"))

Écrit des éléments dans un signal : out \= base avec out\[Indices\] \= valeurs.

== Syntaxe

- #raw("Type de bloc : Assignment");

== Argument d'entrée

/ ports d'entrée: 2 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Écrit des éléments dans un signal : out \= base avec out\[Indices\] \= valeurs.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Utilitaires], 
  [Type], [#raw("Assignment");], 
  [Libellé], [Assignment], 
)
  #strong[Description];

 Écrit des éléments dans un signal (Assignment). Le port 0 est le signal de base ; sa largeur fixe la largeur de sortie ; le port 1 porte les valeurs de remplacement. #raw("Indices"); (base 1) choisit quels éléments de base sont écrasés par les valeurs successives : #raw("out = base");, puis #raw("out[Indices[k]] = values[k]");. Les éléments non listes passent inchangés. Simulation seule (routage a forme vectorielle, comme reshape \/ selector) : pas de chemin de génération de code scalaire.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=20], 
  [Port\_2], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=90, y\=30], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Indices");], [\[1\]], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Assignment], 
  [Famille], [Utilitaires], 
  [Taille rendue], [90 x 60], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= base ; pour chaque k, out\[Indices\[k\]-1\] \= values\[k\]. #strong[Capacités étendues];

 Exécution native seulement (ce bloc n'est pas généré en code).

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/Assignment.cpp", title: "Runtime")


== Exemple

base \[1 2 3 4\], valeurs \[90 70\], Indices \[2 4\] -\> \[1 90 3 70\].

``````matlab
d.blocks={ struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[1 2 3 4])), struct('id','v','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[90 70])), struct('id','a','type','Assignment','inputs',2,'outputs',1,'params',struct('Indices',[2 4])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','b','to','a','fromIndex',0,'toIndex',0), struct('from','v','to','a','fromIndex',0,'toIndex',1), struct('from','a','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.1; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:utility.Selector>)[Selector];, #nlink(<nflow_blocks:utility.Reshape>)[Reshape];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
