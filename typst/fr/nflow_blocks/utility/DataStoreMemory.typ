#import "../nelson_help.typ": *

= DataStoreMemory <nflow_blocks:utility.DataStoreMemory>


#block-icon(image("DataStoreMemory.svg"))

Déclare une mémoire nommée partagée sans fil dans son niveau et les niveaux inférieurs (valeur initiale).

== Syntaxe

- #raw("Type de bloc : DataStoreMemory");

== Argument d'entrée

/ ports d'entrée: Aucun port d entrée (ce bloc n en a aucun).

== Argument de sortie

/ ports de sortie: Aucun port de sortie (ce bloc n en a aucun).

== Description

Déclare une mémoire nommée partagée sans fil dans son niveau et les niveaux inférieurs (valeur initiale).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Utilitaires], 
  [Type], [#raw("DataStoreMemory");], 
  [Libellé], [Data Store Memory], 
)
  #strong[Description];

 Déclare une mémoire nommée (#raw("DataStoreName");) avec une #raw("InitialValue");, sans aucun fil. La mémoire est écrite par des blocs #raw("DataStoreWrite"); et lue par des blocs #raw("DataStoreRead"); qui référencent le même nom.

 Portée : une mémoire est visible dans le niveau (modèle ou sous-système) où elle est placée et dans tous les niveaux inférieurs. Un #raw("DataStoreRead"); ou un #raw("DataStoreWrite"); utilise la mémoire de ce nom la plus proche en remontant la hiérarchie : une mémoire déclarée dans un sous-système masque une mémoire du même nom déclarée au-dessus. Deux mémoires du même nom dans le même niveau sont une erreur (#raw("dataStoreDuplicate");).

 #raw("InitialValue"); est un nombre ou un vecteur : son nombre d'éléments fixe la largeur de la mémoire et de chacune de ses lectures et écritures. Une valeur qui n'est ni un nombre ni une liste de nombres est une erreur.

 Toutes les écritures d'une mémoire s'exécutent avant toutes ses lectures dans le même pas : une lecture renvoie la valeur écrite dans ce pas.

 #strong[Ports];

 Ce bloc n'a aucun port d'entrée.

 Ce bloc n'a aucun port de sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("DataStoreName");], [A], 
  [#raw("InitialValue");], [0], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DataStoreMemory], 
  [Famille], [Utilitaires], 
  [Taille rendue], [70 x 60], 
  [Phases], [INIT], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT : store\[mémoire\] \= InitialValue (scalaire ou vecteur). Le bloc n'a pas de ports. #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust. Chaque mémoire devient un champ d'état #raw("ds_<nom>"); ; une mémoire déclarée dans un sous-système porte le chemin de son sous-système dans le nom du champ (par exemple #raw("ds_M_sub");), et une mémoire vectorielle donne un champ par élément (#raw("ds_V__e0");, #raw("ds_V__e1");, ...).

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/dataStore.cpp", title: "Runtime")


== Exemple

Déclarer la mémoire 'M', y écrire une rampe et la relire dans le même pas.

``````matlab
d.blocks={ struct('id','mem','type','DataStoreMemory','inputs',0,'outputs',0,'params',struct('DataStoreName','M','InitialValue',0)), struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','wr','type','DataStoreWrite','inputs',1,'outputs',0,'params',struct('DataStoreName','M')), struct('id','rd','type','DataStoreRead','inputs',0,'outputs',1,'params',struct('DataStoreName','M')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','wr','fromIndex',0,'toIndex',0), struct('from','rd','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite];, #nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [portée par niveau (mémoire la plus proche en remontant la hiérarchie), erreur de nom en double, mémoires vectorielles],
)

// Auteur: Allan CORNET
