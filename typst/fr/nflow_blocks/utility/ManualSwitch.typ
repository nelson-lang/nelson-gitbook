#import "../nelson_help.typ": *

= ManualSwitch <nflow_blocks:utility.ManualSwitch>


#block-icon(image("ManualSwitch.svg"))

Produit l une de deux valeurs configurées depuis state.

== Syntaxe

- #raw("Block type: ManualSwitch");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Produit l une de deux valeurs configurées depuis state.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs utilitaires], 
  [Type], [#raw("ManualSwitch");], 
  [Libellé], [Toggle Switch], 
)
  #strong[Description];

 Produit l une de deux valeurs configurées depuis state.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=80, y\=25], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("State");], [0], 
  [#raw("OnLabel");], [ON], 
  [#raw("OffLabel");], [OFF], 
  [#raw("OnValue");], [1], 
  [#raw("OffValue");], [0], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("State");
- #raw("OnLabel");
- #raw("OffLabel");
- #raw("OnValue");
- #raw("OffValue"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [ManualSwitch], 
  [Famille], [Blocs utilitaires], 
  [Taille graphique], [80 x 50], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT sans entrée.
- State non nul produit OnValue; State nul produit OffValue.
- OnLabel et OffLabel modifient seulement les libellés UI. #strong[Équation ou règle];

 #latex("y = \\begin{cases} OnValue, & State \\ne 0 \\\\ OffValue, & State = 0 \\end{cases}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/ManualSwitch.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:utility.Switch>)[Switch];, #nlink(<nflow_blocks:source.Constant>)[Constant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
