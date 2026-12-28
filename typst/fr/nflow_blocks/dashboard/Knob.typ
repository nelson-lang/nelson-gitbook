#import "../nelson_help.typ": *

= Knob <nflow_blocks:dashboard.Knob>


#block-icon(image("Knob.svg"))

Définit un paramètre lié en tournant un bouton rotatif.

== Syntaxe

- #raw("Block type: Knob");

== Description

Définit un paramètre lié en tournant un bouton rotatif.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs tableau de bord], 
  [Type], [#raw("Knob");], 
  [Libellé], [Knob], 
)
  #strong[Description];

 Le bloc Knob permet de définir le paramètre lié en tournant un bouton rotatif entre les limites configurées, sur une échelle linéaire ou logarithmique.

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
  [Type de bloc], [Knob], 
  [Famille], [Blocs tableau de bord], 
  [Taille graphique], [110 x 115], 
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

#nlink(<nflow_blocks:dashboard.Lamp>)[Lamp];, #nlink(<nflow_blocks:dashboard.LinearGauge>)[LinearGauge];, #nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage];, #nlink(<nflow_blocks:dashboard.PushButton>)[PushButton];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
