#import "../nelson_help.typ": *

= CallbackButton <nflow_blocks:dashboard.CallbackButton>


#block-icon(image("CallbackButton.svg"))

Exécute un rappel et écrit une valeur lorsqu on clique.

== Syntaxe

- #raw("Block type: CallbackButton");

== Description

Exécute un rappel et écrit une valeur lorsqu on clique.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("CallbackButton");], 
  [Libellé], [Callback Button], 
)
  #strong[Description];

 Le bloc Callback Button exécute la fonction de rappel configurée lorsqu on clique et peut écrire une valeur dans le paramètre lié. Utile pour declencher des actions scriptées depuis le tableau de bord.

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
  [#raw("ShowInitialText");], [off], 
  [#raw("ButtonText");], [Callback Button], 
  [#raw("ButtonType");], [Momentary], 
  [#raw("ClickFcn");], [], 
  [#raw("OnValue");], [1], 
  [#raw("PressDelay");], [500], 
  [#raw("PressFcn");], [], 
  [#raw("RepeatInterval");], [0], 
  [#raw("AutoActivate");], [true], 
  [#raw("fixedAspectRatio");], [off], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("ButtonText");
- #raw("ButtonType");
- #raw("ClickFcn");
- #raw("OnValue");
- #raw("PressDelay");
- #raw("PressFcn");
- #raw("RepeatInterval");
- #raw("AutoActivate");
- #raw("fixedAspectRatio"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [CallbackButton], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [110 x 35], 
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

#nlink(<nflow_blocks:dashboard.CheckBox>)[CheckBox];, #nlink(<nflow_blocks:dashboard.ComboBox>)[ComboBox];, #nlink(<nflow_blocks:dashboard.DashboardScope>)[DashboardScope];, #nlink(<nflow_blocks:dashboard.DashboardDisplay>)[DashboardDisplay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
