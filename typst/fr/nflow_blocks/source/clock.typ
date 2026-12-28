#import "../nelson_help.typ": *

= Clock <nflow_blocks:source.Clock>


#block-icon(image("Clock.svg"))

Produit le temps courant de simulation.

== Syntaxe

- #raw("Block type: Clock");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Produit le temps courant de simulation.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("Clock");], 
  [Libellé], [Clock], 
)
  #strong[Description];

 Produit le temps courant de simulation.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("DisplayTime");], [false], 
  [#raw("Decimation");], [10], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("DisplayTime");
- #raw("Decimation"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Clock], 
  [Famille], [Blocs sources], 
  [Taille graphique], [80 x 80], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT sans entrée.
- Écrit directement ctx.t sur la sortie.
- DisplayTime et décimation ne concernent que l affichage de l icône. #strong[Équation ou règle];

 #latex("y = t"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Clock.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.Ramp>)[Ramp];, #nlink(<nflow_blocks:source.Sin>)[Sin];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
