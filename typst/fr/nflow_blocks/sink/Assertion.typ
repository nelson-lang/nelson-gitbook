#import "../nelson_help.typ": *

= Assertion <nflow_blocks:sink.Assertion>


#block-icon(image("Assertion.svg"))

Vérifie que son entrée est non nulle à chaque pas.

== Syntaxe

- #raw("Block type: Assertion");

== Argument d'entrée

/ u: Signal à vérifier (scalaire ou vecteur, numérique ou booléen).

== Argument de sortie

/ output ports: Aucun port de sortie (ce bloc n’en a pas).

== Description

Vérifie que son entrée est non nulle à chaque pas.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs récepteurs], 
  [Type], [#raw("Assertion");], 
  [Libellé], [Assertion], 
)
  #strong[Description];

 Après chaque pas majeur, le bloc vérifie chaque élément de son entrée. Un élément nul est une assertion en échec, signalée avec le bloc et l’instant du pas.

 Avec StopWhenAssertionFail activé (par défaut), la simulation s’arrête à ce pas et sim lève une erreur qui nomme le bloc et l’instant. Désactivé, la simulation continue et sim émet un avertissement (un par bloc, pour le premier échec).

 Le code généré met à 1 l’indicateur nflow\_assertion\_failed de l’état, et avec StopWhenAssertionFail activé aussi nflow\_stop\_requested, qui termine la boucle du main généré.

 #strong[Paramètres];

 

#table(
  columns: 3,
  table.header([Paramètre], [Valeur par défaut], [Description], ),
  [#raw("Enabled");], [on], [off : le bloc ne vérifie rien.], 
  [#raw("StopWhenAssertionFail");], [on], [on : une assertion en échec arrête la simulation avec une erreur ; off : un avertissement.], 
  [#raw("AssertionFailFcn");], [(vide)], [Non pris en charge : une fonction de rappel non vide est une erreur.], 
  [#raw("SampleTime");], [-1], [Seul -1 (hérité) est pris en charge.], 
)
 #strong[Algorithmes];

 

- AFTER\_STEP : si Enabled et any(u \=\= 0), l’assertion échoue à l’instant t. #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Assertion.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Stop>)[Stop];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
