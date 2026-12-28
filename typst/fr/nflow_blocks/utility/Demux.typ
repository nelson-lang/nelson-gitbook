#import "../nelson_help.typ": *

= Demux <nflow_blocks:utility.Demux>


#block-icon(image("Demux.svg"))

Route une entrée vers plusieurs ports de sortie.

== Syntaxe

- #raw("Block type: Demux");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 2 port(s) de sortie déclare(s).

== Description

Route une entrée vers plusieurs ports de sortie.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs utilitaires], 
  [Type], [#raw("Demux");], 
  [Libellé], [Demux], 
)
  #strong[Description];

 Route une entrée vers plusieurs ports de sortie.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=20], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=8, y\=10], 
  [Port\_2], [Signal numérique produit par le bloc.], [right], [x\=8, y\=30], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Outputs");], [2], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Outputs"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Demux], 
  [Famille], [Blocs utilitaires], 
  [Taille graphique], [8 x 40], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Le manifest contrôle le nombre de sorties.
- Le bloc est un utilitaire de routage de graphe plutôt qu une transformation numérique avec état. #strong[Équation ou règle];

 #latex("y_i = u"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


== Voir aussi

#nlink(<nflow_blocks:utility.Mux>)[Mux];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
