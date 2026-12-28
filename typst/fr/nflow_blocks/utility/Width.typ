#import "../nelson_help.typ": *

= Width <nflow_blocks:utility.Width>


#block-icon(image("Width.svg"))

Sort le nombre d éléments (largeur) de son signal d entrée, sous forme scalaire.

== Syntaxe

- #raw("Type de bloc : Width");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Sort le nombre d éléments (largeur) de son signal d entrée, sous forme scalaire.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Utilitaires], 
  [Type], [#raw("Width");], 
  [Libellé], [Width], 
)
  #strong[Description];

 Sort le nombre d'éléments du signal d'entrée sous forme de constante scalaire (Width). Aide a la modélisation \/ introspection, p. ex. piloter un gain ou une borne de boucle par la largeur d'un bus ou d'un vecteur. La sortie est toujours scalaire quelle que soit la largeur d'entrée. Interpréteur seul : le générateur de code aplatit les signaux vectoriels en fils scalaires avant l'émission par bloc, donc un modèle contenant un bloc width est signalé comme non générable.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=25], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=80, y\=25], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#emph[aucun];], [], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Width], 
  [Famille], [Utilitaires], 
  [Taille rendue], [80 x 50], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= nombre d'éléments du signal d'entrée (scalaire). #strong[Capacités étendues];

 Exécution native seulement (ce bloc n'est pas généré en code).

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/Width.cpp", title: "Runtime")


== Exemple

Une constante \[10 20 30\] (largeur 3) vers un bloc width sort 3.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[10 20 30])), struct('id','wd','type','Width','inputs',1,'outputs',1,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','wd','fromIndex',0,'toIndex',0), struct('from','wd','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:utility.Mux>)[Mux];, #nlink(<nflow_blocks:utility.Demux>)[Demux];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
