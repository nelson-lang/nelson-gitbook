#import "../nelson_help.typ": *

= DashboardDisplay <nflow_blocks:dashboard.DashboardDisplay>


#block-icon(image("DashboardDisplay.svg"))

Affiche la valeur courante d un signal lié sous forme de texte.

== Syntaxe

- #raw("Block type: DashboardDisplay");

== Description

Affiche la valeur courante d un signal lié sous forme de texte.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("DashboardDisplay");], 
  [Libellé], [Display], 
)
  #strong[Description];

 Le bloc Display affiche la valeur instantanée du signal lié sous forme de texte, selon le format numérique choisi. Il se met à jour après chaque pas de simulation.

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
  [#raw("Format");], [short], 
  [#raw("Alignment");], [Center], 
  [#raw("Opacity");], [1], 
  [#raw("Layout");], [Préserve dimensions], 
  [#raw("FormatString");], [%d], 
  [#raw("GridColor");], [\[0.502, 0.502, 0.502\]], 
  [#raw("ShowGrid");], [on], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("Format");
- #raw("Alignment");
- #raw("Opacity");
- #raw("Layout");
- #raw("FormatString");
- #raw("GridColor");
- #raw("ShowGrid"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [DashboardDisplay], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [180 x 40], 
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

#nlink(<nflow_blocks:dashboard.Edit>)[Edit];, #nlink(<nflow_blocks:dashboard.Gauge>)[Gauge];, #nlink(<nflow_blocks:dashboard.HalfGauge>)[HalfGauge];, #nlink(<nflow_blocks:dashboard.Knob>)[Knob];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
