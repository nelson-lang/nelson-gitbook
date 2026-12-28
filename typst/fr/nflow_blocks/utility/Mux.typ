#import "../nelson_help.typ": *

= Mux <nflow_blocks:utility.Mux>


#block-icon(image("Mux.svg"))

Regroupe plusieurs routes d entrée vers une route de sortie.

== Syntaxe

- #raw("Block type: Mux");

== Argument d'entrée

/ input ports: 2 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Regroupe plusieurs routes d entrée vers une route de sortie.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs utilitaires], 
  [Type], [#raw("Mux");], 
  [Libellé], [Mux], 
)
  #strong[Description];

 Regroupe plusieurs routes d entrée vers une route de sortie.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=10], 
  [Port\_2], [Signal numérique lu par le bloc.], [left], [x\=0, y\=30], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=8, y\=20], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Inputs");], [2], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Inputs"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Mux], 
  [Famille], [Blocs utilitaires], 
  [Taille graphique], [8 x 40], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Le paramètre Inputs contrôle le nombre d entrées exposées.
- Utilise comme utilitaire de routage de graphe plutôt que comme transformation numérique avec état. #strong[Équation ou règle];

 output route carries configured inputs

 #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


== Voir aussi

#nlink(<nflow_blocks:utility.Demux>)[Demux];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
