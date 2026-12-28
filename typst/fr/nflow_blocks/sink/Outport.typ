#import "../nelson_help.typ": *

= Outport <nflow_blocks:sink.Outport>


#block-icon(image("Outport.svg"))

Port de sortie d'un modèle ou d'un sous-système.

== Syntaxe

- #raw("Block type: Outport");

== Description

Port de sortie d'un modèle ou d'un sous-système.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs puits], 
  [Type], [#raw("Outport");], 
  [Libellé], [Out], 
)
  #strong[Description];

 Les blocs Outport d'un niveau de diagramme sont ses sorties. Dans un sous-système, chaque Outport est un port de sortie du bloc SubSystem, dans l'ordre du paramètre #raw("Port"); ; au niveau du modèle, ce sont les sorties du modèle : le vecteur de sortie y de #nlink(<nflow_engine:linmod>)[linmod];, les sorties du code généré et d'un FMU exporté.

 Les numéros de port d'un niveau sont des entiers à partir de 1, chacun utilisé une fois : sinon la simulation s'arrête sur #raw("duplicatePortNumber"); ou #raw("invalidPortNumber");, qui nomment les blocs.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 3,
  table.header([Port], [Rôle], [Côté], ),
  [Port\_1], [Signal envoyé hors du niveau.], [left], 
)
 #strong[Sortie(s)];

 Ce bloc ne déclare aucun port de sortie.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("Port");], [1], [Numéro du port (1..N) : fixe l'ordre des sorties du niveau. Un nouvel Outport prend le numéro suivant ; en supprimer un renumérote les autres.], 
  [#raw("name");], [], [Nom du port ; l'identifiant du bloc s'il est vide.], 
  [#raw("PortDimensions");], [-1], [Dimensions du signal ; -1 les hérite.], 
  [#raw("OutDataTypeStr");], [Inherit: auto], [Type de données du signal.], 
  [#raw("SampleTime");], [-1], [Période d'échantillonnage ; -1 l'hérite.], 
  [#raw("Unit");], [inherit], [Unité physique du signal.], 
  [#raw("InitialOutput");], [\[\]], [Sortie d'un sous-système conditionnel avant sa première exécution, et quand il est désactivé si OutputWhenDisabled vaut reset (\[\] donne 0).], 
  [#raw("OutputWhenDisabled");], [held], [held : un sous-système activé (ou d'action) désactivé garde sa dernière sortie ; reset : la sortie revient à InitialOutput.], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Outport], 
  [Famille], [Blocs puits], 
  [Phases], [-], 
)
 #strong[Algorithmes];

 

- Aucune phase propre : le bloc SubSystem lit le signal qui l'alimente.
- Un sous-système activé ou d'action désactivé garde la sortie (held) ou la remet à InitialOutput (reset). #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Goto.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.Inport>)[Inport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];, #nlink(<nflow_blocks:sink.Goto>)[Goto];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [nouveau bloc : le port de sortie d'un niveau de diagramme],
)

// Auteur: Allan CORNET
