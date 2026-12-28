#import "../nelson_help.typ": *

= Stop <nflow_blocks:sink.Stop>


#block-icon(image("Stop.svg"))

Termine le run à la fin du pas ou son entrée devient non nulle pour la première fois.

== Syntaxe

- #raw("Type de bloc : Stop");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: Aucun port de sortie (ce bloc n en possède aucun).

== Description

Termine le run à la fin du pas ou son entrée devient non nulle pour la première fois.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Puits], 
  [Type], [#raw("Stop");], 
  [Libellé], [Stop], 
)
  #strong[Description];

 Arrête la simulation à la fin du pas ou son entrée devient non nulle pour la première fois, en positionnant #raw("SimCtx::stopRequested"); (respecte par la boucle à pas fixe et par la boucle solveur). Typiquement piloté par un bloc de comparaison ou de test d'intervalle pour arrêter sur condition. Une entrée, aucune sortie ; natif seulement.

 Enregistre en phase AFTER\_STEP afin d'observer les sorties stabilisées de chaque pas avant de décider d'arrêter.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=20], 
)
 Ce bloc n'a aucun port de sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#emph[none];], [], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Stop], 
  [Famille], [Puits], 
  [Taille rendue], [40 x 40], 
  [Phases], [AFTER\_STEP], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- AFTER\_STEP : si un élément d'entrée !\= 0, positionner stopRequested \= true. #strong[Capacités étendues];

 Exécution native seulement (ce bloc n'est pas généré en code).

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Stop.cpp", title: "Runtime")


== Exemple

Arrêter le run dès qu'une source échelon s'active a t \= 0.45.

``````matlab
d.blocks={ struct('id','s','type','Step','inputs',0,'outputs',1,'params',struct('Time',0.45)), struct('id','stop','type','Stop','inputs',1,'outputs',0,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','stop','fromIndex',0,'toIndex',0), struct('from','s','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];, #nlink(<nflow_blocks:logic.IntervalTest>)[IntervalTest];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
