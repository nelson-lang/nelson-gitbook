#import "../nelson_help.typ": *

= MultiStateImage <nflow_blocks:dashboard.MultiStateImage>


#block-icon(image("MultiStateImage.svg"))

Affiche une image parmi plusieurs selon un signal lié.

== Syntaxe

- #raw("Block type: MultiStateImage");

== Description

Affiche une image parmi plusieurs selon un signal lié.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("MultiStateImage");], 
  [Libellé], [MultiStateImage], 
)
  #strong[Description];

 Le bloc MultiStateImage affiche une image parmi un ensemble configuré, choisie selon la valeur du signal lié. Les valeurs sans état correspondant utilisent l image par défaut.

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
  [#raw("States");], [\[{"State": 0, "Size": \[0, 0\], "Image": "", "Thumbnail": ""}\]], 
  [#raw("DefaultImage");], [{"Size": \[0, 0\], "Image": "", "Thumbnail": ""}], 
  [#raw("ScaleMode");], [Fill with fixed aspect ratio], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("States");
- #raw("DefaultImage");
- #raw("ScaleMode"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [MultiStateImage], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [190 x 180], 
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

#nlink(<nflow_blocks:dashboard.PushButton>)[PushButton];, #nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge];, #nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton];, #nlink(<nflow_blocks:dashboard.RockerSwitch>)[RockerSwitch];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
