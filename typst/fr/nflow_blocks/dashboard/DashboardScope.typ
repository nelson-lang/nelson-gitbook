#import "../nelson_help.typ": *

= DashboardScope <nflow_blocks:dashboard.DashboardScope>


#block-icon(image("DashboardScope.svg"))

Trace les signaux liés en fonction du temps de simulation.

== Syntaxe

- #raw("Block type: DashboardScope");

== Description

Trace les signaux liés en fonction du temps de simulation.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("DashboardScope");], 
  [Libellé], [Dashboard Scope], 
)
  #strong[Description];

 Le bloc Dashboard Scope affiche un ou plusieurs signaux liés sous forme de courbes sur une fenêtre temporelle glissante. Il échantillonne les signaux connectés après chaque pas de simulation et rafraîchit le trace, permettant de suivre l evolution des signaux pendant l exécution.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

 #strong[Sortie(s)];

 Ce bloc ne déclare aucune sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("LabelPosition");], [Hide], 
  [#raw("Binding");], [], 
  [#raw("ShowInitialText");], [on], 
  [#raw("TimeSpan");], [auto], 
  [#raw("LegendPosition");], [Top], 
  [#raw("ScaleAtStop");], [on], 
  [#raw("UpdateMode");], [Wrap], 
  [#raw("NormalizeYAxis");], [off], 
  [#raw("TicksPosition");], [Outside], 
  [#raw("TickLabels");], [All], 
  [#raw("Grid");], [All], 
  [#raw("Border");], [on], 
  [#raw("Markers");], [off], 
  [#raw("FontColor");], [\[0, 0, 0\]], 
  [#raw("YLimits");], [\[-3, 3\]], 
  [#raw("Colors");], [\[\]], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("TimeSpan");
- #raw("LegendPosition");
- #raw("ScaleAtStop");
- #raw("UpdateMode");
- #raw("NormalizeYAxis");
- #raw("TicksPosition");
- #raw("TickLabels");
- #raw("Grid");
- #raw("Border");
- #raw("Markers");
- #raw("FontColor");
- #raw("YLimits");
- #raw("Colors"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DashboardScope], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [230 x 165], 
  [Phases], [INIT, AFTER\_STEP], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT réinitialise le widget a son affichage initial.
- AFTER\_STEP échantillonne le signal lié et rafraîchit l affichage.
- Le bloc ne fait que visualiser le signal; il ne déclare aucun port de signal en entrée ou sortie. #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/dashboard/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/DashboardHandlers.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:dashboard.DashboardDisplay>)[DashboardDisplay];, #nlink(<nflow_blocks:dashboard.Edit>)[Edit];, #nlink(<nflow_blocks:dashboard.Gauge>)[Gauge];, #nlink(<nflow_blocks:dashboard.HalfGauge>)[HalfGauge];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
