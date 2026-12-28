#import "../nelson_help.typ": *

= Inport <nflow_blocks:source.Inport>


#block-icon(image("Inport.svg"))

Port d'entrée d'un modèle ou d'un sous-système.

== Syntaxe

- #raw("Block type: Inport");

== Description

Port d'entrée d'un modèle ou d'un sous-système.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("Inport");], 
  [Libellé], [In], 
)
  #strong[Description];

 Les blocs Inport d'un niveau de diagramme sont ses entrées. Dans un sous-système, chaque Inport est un port d'entrée du bloc SubSystem, dans l'ordre du paramètre #raw("Port"); ; au niveau du modèle, ce sont les entrées du modèle : le vecteur d'entrée u de #nlink(<nflow_engine:linmod>)[linmod];, les entrées du code généré et d'un FMU exporté.

 Les numéros de port d'un niveau sont des entiers à partir de 1, chacun utilisé une fois : sinon la simulation s'arrête sur #raw("duplicatePortNumber"); ou #raw("invalidPortNumber");, qui nomment les blocs.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucun port d'entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 3,
  table.header([Port], [Rôle], [Côté], ),
  [Port\_1], [Valeur du port d'entrée du niveau.], [right], 
)
 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("Port");], [1], [Numéro du port (1..N) : fixe l'ordre des entrées du niveau. Un nouvel Inport prend le numéro suivant ; en supprimer un renumérote les autres.], 
  [#raw("name");], [], [Nom du port (code généré, linmod, ports d'un sous-système) ; l'identifiant du bloc s'il est vide.], 
  [#raw("PortDimensions");], [-1], [Dimensions du signal ; -1 les hérite.], 
  [#raw("OutDataTypeStr");], [Inherit: auto], [Type de données du signal (double, single, int8..uint64, boolean, ou Inherit: auto).], 
  [#raw("SampleTime");], [-1], [Période d'échantillonnage ; -1 l'hérite.], 
  [#raw("Unit");], [inherit], [Unité physique du signal.], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Inport], 
  [Famille], [Blocs sources], 
  [Phases], [OUTPUT], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT : sa sortie porte le signal qui entre dans le port d'entrée correspondant du bloc SubSystem (0 au niveau du modèle, sauf si linmod ou l'appelant le fixe). #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/From.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Outport>)[Outport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];, #nlink(<nflow_blocks:source.From>)[From];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [nouveau bloc : le port d'entrée d'un niveau de diagramme],
)

// Auteur: Allan CORNET
