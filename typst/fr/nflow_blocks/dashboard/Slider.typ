#import "../nelson_help.typ": *

= Slider <nflow_blocks:dashboard.Slider>


#block-icon(image("Slider.svg"))

Définit un paramètre lié en deplacant un curseur linéaire.

== Syntaxe

- #raw("Block type: Slider");

== Description

Définit un paramètre lié en deplacant un curseur linéaire.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("Slider");], 
  [Libellé], [Slider], 
)
  #strong[Description];

 Le bloc Slider permet de définir le paramètre lié en deplacant un curseur le long d une glissiere linéaire entre les limites configurées.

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
  [#raw("ScaleType");], [Linear], 
  [#raw("Limits");], [\[0, -1, 100\]], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("LabelPosition");
- #raw("Binding");
- #raw("ShowInitialText");
- #raw("ScaleType");
- #raw("Limits"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Slider], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [200 x 90], 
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

#nlink(<nflow_blocks:dashboard.SliderSwitch>)[SliderSwitch];, #nlink(<nflow_blocks:dashboard.ToggleSwitch>)[ToggleSwitch];, #nlink(<nflow_blocks:dashboard.CallbackButton>)[CallbackButton];, #nlink(<nflow_blocks:dashboard.CheckBox>)[CheckBox];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
