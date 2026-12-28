#import "../nelson_help.typ": *

= IntervalTestDynamic <nflow_blocks:logic.IntervalTestDynamic>


#block-icon(image("IntervalTestDynamic.svg"))

Comme IntervalTest mais les bornes proviennent des ports d entrée (lo, u, up).

== Syntaxe

- #raw("Type de bloc : IntervalTestDynamic");

== Argument d'entrée

/ ports d'entrée: 3 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Comme IntervalTest mais les bornes proviennent des ports d entrée (lo, u, up).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Logique \/ Opérations sur les bits], 
  [Type], [#raw("IntervalTestDynamic");], 
  [Libellé], [Interval Test Dynamic], 
)
  #strong[Description];

 Variante pilotée par signaux de #raw("IntervalTest"); : au lieu de paramètres, la borne basse, la valeur et la borne haute proviennent des ports d'entrée 1, 2 et 3, de sorte que la fenêtre d'acceptation peut bouger à l'exécution. Sortie 1 quand #raw("lo <= u <= up");. #raw("IntervalClosedLeft");\/#raw("IntervalClosedRight"); contrôlent l'inclusion des bornes. Élément par élément sur la largeur de la valeur ; les bornes scalaires sont diffusées.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=20], 
  [Port\_2], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=40], 
  [Port\_3], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=60], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=100, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("IntervalClosedLeft");], [1], 
  [#raw("IntervalClosedRight");], [1], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [IntervalTestDynamic], 
  [Famille], [Logique \/ Opérations sur les bits], 
  [Taille rendue], [100 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : lit port 0 \= borne basse, port 1 \= valeur, port 2 \= borne haute ; out \= 1 si la valeur est dans l'intervalle (éventuellement ouvert). #strong[Équation ou règle];

 #latex("y = \\begin{cases} 1 & \\text{lo} \\le u \\le \\text{up} \\\\ 0 & \\text{otherwise} \\end{cases}"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/IntervalTestDynamic.cpp", title: "Runtime")


== Exemple

Fournir lo\=1, u\=rampe, up\=3 et enregistrer quand la rampe entre dans la fenêtre.

``````matlab
d.blocks={ struct('id','lo','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','u','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','up','type','Constant','inputs',0,'outputs',1,'params',struct('Value',3)), struct('id','it','type','IntervalTestDynamic','inputs',3,'outputs',1,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','lo','to','it','fromIndex',0,'toIndex',0), struct('from','u','to','it','fromIndex',0,'toIndex',1), struct('from','up','to','it','fromIndex',0,'toIndex',2), struct('from','it','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:logic.IntervalTest>)[IntervalTest];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
