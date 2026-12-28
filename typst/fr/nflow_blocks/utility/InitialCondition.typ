#import "../nelson_help.typ": *

= InitialCondition <nflow_blocks:utility.InitialCondition>


#block-icon(image("InitialCondition.svg"))

Force la sortie a InitialValue au premier pas, puis transmet l entrée.

== Syntaxe

- #raw("Type de bloc : InitialCondition");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Force la sortie a InitialValue au premier pas, puis transmet l entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Utilitaires], 
  [Type], [#raw("InitialCondition");], 
  [Libellé], [IC], 
)
  #strong[Description];

 Émet le paramètre #raw("InitialValue"); au temps de simulation 0 puis transmet l'entrée inchangée à chaque pas suivant (t \> 0). Utile pour amorcer une boucle algébrique ou définir la valeur d'un signal de retour avant que le premier échantillon réel soit disponible. Transparent pour t \> 0.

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
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=90, y\=25], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("InitialValue");], [0], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [InitialCondition], 
  [Famille], [Utilitaires], 
  [Taille rendue], [90 x 50], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= (t \> 0) ? u : InitialValue. #strong[Équation ou règle];

 #latex("y(t) = \\begin{cases} \\text{InitialValue} & t = 0 \\\\ u(t) & t > 0 \\end{cases}"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/InitialCondition.cpp", title: "Runtime")


== Exemple

Casser une boucle algébrique en amorcant le premier échantillon a 5.

``````matlab
d.blocks={ struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','ic','type','InitialCondition','inputs',1,'outputs',1,'params',struct('InitialValue',5)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','ic','fromIndex',0,'toIndex',0), struct('from','ic','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.5; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
