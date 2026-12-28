#import "../nelson_help.typ": *

= Lamp <nflow_blocks:dashboard.Lamp>


#block-icon(image("Lamp.svg"))

Affiche un voyant colore qui change selon un signal lié.

== Syntaxe

- #raw("Block type: Lamp");

== Description

Affiche un voyant colore qui change selon un signal lié.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("Lamp");], 
  [Libellé], [Lamp], 
)
  #strong[Description];

 Le bloc Lamp affiche un voyant colore dont la couleur dépend de la valeur du signal lié. Des correspondances valeur-couleur définissent les couleurs d état; les autres valeurs utilisent la couleur par défaut.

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
  [#raw("ColorDefault");], [\[0.7529411764705882, 0.7529411764705882, 0.7529411764705882\]], 
  [#raw("StateColors");], [\[{"Value": 0, "Color": \[0.39215686274509803, 0.8313725490196079, 0.07450980392156863\]}\]], 
  [#raw("Opacity");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("ColorDefault");
- #raw("StateColors");
- #raw("Opacity"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Lamp], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [65 x 60], 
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

#nlink(<nflow_blocks:dashboard.LinearGauge>)[LinearGauge];, #nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage];, #nlink(<nflow_blocks:dashboard.PushButton>)[PushButton];, #nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
