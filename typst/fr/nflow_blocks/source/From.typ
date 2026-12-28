#import "../nelson_help.typ": *

= From <nflow_blocks:source.From>


#block-icon(image("From.svg"))

Lit le signal du bloc Goto de même étiquette.

== Syntaxe

- #raw("Block type: From");

== Description

Lit le signal du bloc Goto de même étiquette.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("From");], 
  [Libellé], [From], 
)
  #strong[Description];

 Le bloc From délivre le signal qui entre dans le bloc Goto de même #raw("GotoTag");, dans le même niveau de diagramme : une paire Goto\/From remplace un fil.

 Un bloc From doit trouver son bloc Goto : sinon la simulation s'arrête sur l'erreur #raw("unmatchedFromTag");, qui nomme le bloc et l'étiquette. Une entrée de modèle est un bloc #nlink(<nflow_blocks:source.Inport>)[Inport];, pas un bloc From sans Goto.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucun port d'entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 3,
  table.header([Port], [Rôle], [Côté], ),
  [Port\_1], [Signal écrit par le bloc Goto de même étiquette.], [right], 
)
 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Signification], ),
  [#raw("GotoTag");], [A], [Étiquette du bloc Goto à lire, dans le même niveau de diagramme.], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [From], 
  [Famille], [Blocs sources], 
  [Phases], [OUTPUT], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT.
- Recopie le signal qui alimente le bloc Goto de même GotoTag (forme, type et complexité compris). #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d'implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/From.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Goto>)[Goto];, #nlink(<nflow_blocks:source.Inport>)[Inport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [renommé depuis labelSource (un type du standard de fait) ; son étiquette est GotoTag seulement],
)

// Auteur: Allan CORNET
