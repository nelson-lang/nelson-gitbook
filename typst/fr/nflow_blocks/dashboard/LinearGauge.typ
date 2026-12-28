#import "../nelson_help.typ": *

= LinearGauge <nflow_blocks:dashboard.LinearGauge>


#block-icon(image("LinearGauge.svg"))

Affiche un signal lié sur une échelle linéaire droite.

== Syntaxe

- #raw("Block type: LinearGauge");

== Description

Affiche un signal lié sur une échelle linéaire droite.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("LinearGauge");], 
  [Libellé], [Linear Gauge], 
)
  #strong[Description];

 Le bloc Linear Gauge affiche la valeur du signal lié sous forme d un curseur se deplacant le long d une échelle linéaire droite entre les limites configurées.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

 #strong[Sortie(s)];

 Ce bloc ne déclare aucune sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("LabelPosition");], [Top], 
  [#raw("Binding");], [], 
  [#raw("ShowInitialText");], [on], 
  [#raw("ScaleColors");], [\[\]], 
  [#raw("Limits");], [\[0, -1, 100\]], 
  [#raw("FontColor");], [\[0, 0, 0\]], 
  [#raw("Opacity");], [1], 
  [#raw("ScaleDirection");], [Clockwise], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("ScaleColors");
- #raw("Limits");
- #raw("FontColor");
- #raw("Opacity");
- #raw("ScaleDirection"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [LinearGauge], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [210 x 90], 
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

#nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage];, #nlink(<nflow_blocks:dashboard.PushButton>)[PushButton];, #nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge];, #nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
