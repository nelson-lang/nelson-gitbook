#import "../nelson_help.typ": *

= RadioButton <nflow_blocks:dashboard.RadioButton>


#block-icon(image("RadioButton.svg"))

Sélectionne une valeur parmi un groupe de boutons radio.

== Syntaxe

- #raw("Block type: RadioButton");

== Description

Sélectionne une valeur parmi un groupe de boutons radio.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("RadioButton");], 
  [Libellé], [Radio Button], 
)
  #strong[Description];

 Le bloc Radio Button présente un groupe d options mutuellement exclusives et écrit la valeur de l option sélectionnée dans le paramètre lié.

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
  [#raw("ButtonGroupName");], [Group], 
  [#raw("States");], [\[{"Value": 0, "Label": "Label1"}, {"Value": 1, "Label": "Label2"}, {"Value": 2, "Label": "Label3"}\]], 
  [#raw("UseEnumeratedDataType");], [off], 
  [#raw("EnumeratedDataType");], [], 
  [#raw("Opacity");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("ButtonGroupName");
- #raw("States");
- #raw("UseEnumeratedDataType");
- #raw("EnumeratedDataType");
- #raw("Opacity"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [RadioButton], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [135 x 115], 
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

#nlink(<nflow_blocks:dashboard.RockerSwitch>)[RockerSwitch];, #nlink(<nflow_blocks:dashboard.RotarySwitch>)[RotarySwitch];, #nlink(<nflow_blocks:dashboard.Slider>)[Slider];, #nlink(<nflow_blocks:dashboard.SliderSwitch>)[SliderSwitch];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
