#import "../nelson_help.typ": *

= PushButton <nflow_blocks:dashboard.PushButton>


#block-icon(image("PushButton.svg"))

Écrit une valeur dans un paramètre lié lorsqu on l actionne.

== Syntaxe

- #raw("Block type: PushButton");

== Description

Écrit une valeur dans un paramètre lié lorsqu on l actionne.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("PushButton");], 
  [Libellé], [Push Button], 
)
  #strong[Description];

 Le bloc Push Button écrit une valeur dans le paramètre lié lorsqu on l actionne. Il peut fonctionner en mode momentané ou verrouille, et afficher un libellé ou une icône.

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
  [#raw("ButtonText");], [Button], 
  [#raw("OnValue");], [1], 
  [#raw("Opacity");], [1], 
  [#raw("ButtonType");], [Momentary], 
  [#raw("Icon");], [None], 
  [#raw("CustomIcon");], [], 
  [#raw("IconAlignment");], [Left], 
  [#raw("IconOnColor");], [\[0, 0.39215686274509803, 0\]], 
  [#raw("IconOffColor");], [\[0, 1, 0\]], 
  [#raw("IconColor");], [Off], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("ButtonText");
- #raw("OnValue");
- #raw("Opacity");
- #raw("ButtonType");
- #raw("Icon");
- #raw("CustomIcon");
- #raw("IconAlignment");
- #raw("IconOnColor");
- #raw("IconOffColor");
- #raw("IconColor"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [PushButton], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [91 x 44], 
  [Phases], [aucune], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Le bloc ne déclare aucune phase de simulation; il est piloté par le tableau de bord, pas par le solveur.
- L interaction utilisateur écrit la valeur choisie dans le paramètre lié avant ou pendant l exécution.
- Le bloc ne déclare aucun port de signal en entrée ou sortie. #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/dashboard/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/DashboardHandlers.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge];, #nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton];, #nlink(<nflow_blocks:dashboard.RockerSwitch>)[RockerSwitch];, #nlink(<nflow_blocks:dashboard.RotarySwitch>)[RotarySwitch];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
