#import "../nelson_help.typ": *

= Goto <nflow_blocks:sink.Goto>


#block-icon(image("Goto.svg"))

Envoie son signal d'entrée aux blocs From de même étiquette.

== Syntaxe

- #raw("Block type: Goto");

== Description

Envoie son signal d'entrée aux blocs From de même étiquette.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs puits], 
  [Type], [#raw("Goto");], 
  [Libellé], [Goto], 
)
  #strong[Description];

 Le bloc Goto envoie son signal d'entrée à chaque bloc From de même #raw("GotoTag");, dans le même niveau de diagramme.

 Deux blocs Goto d'un même niveau de diagramme ne peuvent pas partager une étiquette : la simulation (et la génération de code) s'arrête sur l'erreur #raw("duplicateGotoTag");, qui nomme les deux blocs. Une sortie de modèle est un bloc #nlink(<nflow_blocks:sink.Outport>)[Outport];.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 3,
  table.header([Port], [Rôle], [Côté], ),
  [Port\_1], [Signal envoyé aux blocs From de même étiquette.], [left], 
)
 #strong[Sortie(s)];

 Ce bloc ne déclare aucun port de sortie.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("GotoTag");], [A], [Étiquette lue par les blocs From du même niveau de diagramme.], 
  [#raw("ShowNode");], [true], [Affiche l'étiquette sur le bloc dans l'éditeur.], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Goto], 
  [Famille], [Blocs puits], 
  [Phases], [-], 
)
 #strong[Algorithmes];

 

- Aucune phase propre : les blocs From lisent le signal qui l'alimente. #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Goto.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.From>)[From];, #nlink(<nflow_blocks:sink.Outport>)[Outport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [renommé depuis labelSink (un type du standard de fait) ; son étiquette est GotoTag seulement],
)

// Auteur: Allan CORNET
