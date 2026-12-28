#import "../nelson_help.typ": *

= SignalConversion <nflow_blocks:utility.SignalConversion>


#block-icon(image("SignalConversion.svg"))

Passe-plat qui recopie son entrée vers sa sortie inchangée (point de conversion).

== Syntaxe

- #raw("Type de bloc : SignalConversion");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Passe-plat qui recopie son entrée vers sa sortie inchangée (point de conversion).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Utilitaires], 
  [Type], [#raw("SignalConversion");], 
  [Libellé], [Signal Conversion], 
)
  #strong[Description];

 Un passe-plat qui recopie son entrée vers sa sortie sans la modifier. Il marque un point de conversion de signal explicite dans un diagramme (frontière de copie contigue \/ spécification de signal) ; la valeur est identique, c'est donc une identité élément par élément. Scalaire ou vecteur.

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
  [#emph[aucun];], [], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [SignalConversion], 
  [Famille], [Utilitaires], 
  [Taille rendue], [90 x 50], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= in, élément par élément. #strong[Équation ou règle];

 #latex("y = u"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/SignalConversion.cpp", title: "Runtime")


== Exemple

L'entrée 5 passe inchangée a 5.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',5)), struct('id','s','type','SignalConversion','inputs',1,'outputs',1,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','s','fromIndex',0,'toIndex',0), struct('from','s','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== Voir aussi

#nlink(<nflow_blocks:utility.DataTypeConversion>)[DataTypeConversion];, #nlink(<nflow_blocks:utility.Reshape>)[Reshape];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
