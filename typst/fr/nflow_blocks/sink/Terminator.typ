#import "../nelson_help.typ": *

= Terminator <nflow_blocks:sink.Terminator>


#block-icon(image("Terminator.svg"))

Consomme un signal intentionnellement inutilise.

== Syntaxe

- #raw("Block type: Terminator");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Description

Consomme un signal intentionnellement inutilise.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs puits], 
  [Type], [#raw("Terminator");], 
  [Libellé], [Terminator], 
)
  #strong[Description];

 Consomme un signal intentionnellement inutilise.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=20], 
)
 #strong[Sortie(s)];

 Ce bloc ne déclare aucune sortie.

 #strong[Paramètres];

 Aucun paramètre de bloc n est déclaré dans le manifest.

 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Terminator], 
  [Famille], [Blocs puits], 
  [Taille graphique], [40 x 40], 
  [Phases], [none], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Aucun calcul et aucun port de sortie.
- Utilise pour rendre explicites les fins de signaux inutilisées. #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Terminator.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.Display>)[Display];, #nlink(<nflow_blocks:sink.Scope>)[Scope];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
