#import "../../nelson_help.typ": *

= wordcloud properties <graphics:2_graphics_objects.4_properties.nelson.graphics.wordcloud.properties>

Propriétés de l'objet graphique wordcloud.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[wordcloud];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation utilisées par les outils interactifs.], [Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet annotation associé ou handle graphique vide.], 
  [#strong[BeingDeleted];], [Nelson calcule cette valeur pendant les opérations graphiques.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[Box];], [contrôle si le cadre du graphique est affiché.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle si un callback interrompant est mis en file ou annule.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute quand l'objet reçoit un événement souris.], [Type: valeur de callback. Valeurs prises en charge: \[\], function handle, vecteur de caractères, string scalaire ou tableau de callback.], 
  [#strong[Children];], [les opérations de parentage mettent à jour ce vecteur.], [Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide.], 
  [#strong[Color];], [définit la couleur par défaut utilisée pour les mots rendus.], [Type: valeur de couleur ou matrice de couleurs. Valeurs prises en charge: noms courts de couleur, triplet RGB dans \[0,1\], couleur hexadécimale ou matrice n-par-3.], 
  [#strong[ContextMenu];], [associe le menu utilisé par les actions de clic contextuel.], [Type: handle graphique scalaire. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[CreateFcn];], [s'exécute quand l'objet est créé.], [Type: valeur de callback. Valeurs prises en charge: \[\], function handle, vecteur de caractères, string scalaire ou tableau de callback.], 
  [#strong[DeleteFcn];], [s'exécute quand l'objet est supprimé.], [Type: valeur de callback. Valeurs prises en charge: \[\], function handle, vecteur de caractères, string scalaire ou tableau de callback.], 
  [#strong[DisplayName];], [met à jour le libellé utilisé par les légendes et l'identification.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[FontName];], [définit la famille de police utilisée pour afficher les mots.], [Type: texte. Valeurs prises en charge: nom de police installée comme vecteur de caractères ou string scalaire.], 
  [#strong[HandleVisibility];], [contrôle si les fonctions de recherche de handles peuvent trouver l'objet.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[HighlightColor];], [définit la couleur utilisée par les mots surlignes.], [Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans \[0,1\] ou couleur hexadécimale.], 
  [#strong[HitTest];], [inclut ou exclut l'objet du test de clic souris.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Interruptible];], [contrôle si un callback en cours peut être interrompu.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[InnerPosition];], [stocke le rectangle intérieur du graphique.], [Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies \[left bottom width height\].], 
  [#strong[Layout];], [stocke les informations de placement en disposition tuilée.], [Type: handle graphique scalaire. Valeurs prises en charge: \[\] ou handle d'options de disposition.], 
  [#strong[LayoutNum];], [sélectionne la variante déterministe de placement.], [Type: scalaire numérique fini. Valeurs prises en charge: entiers positifs.], 
  [#strong[MaxDisplayWords];], [définit le nombre maximal de mots affichés.], [Type: scalaire numérique fini. Valeurs prises en charge: entiers non négatifs.], 
  [#strong[Parent];], [définit le conteneur graphique parent utilisé par l'objet.], [Type: handle graphique scalaire. Valeurs prises en charge: handle figure.], 
  [#strong[PickableParts];], [contrôle si les parties visibles ou toutes les parties peuvent être sélectionnées.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[OuterPosition];], [stocke le rectangle extérieur du graphique.], [Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies \[left bottom width height\].], 
  [#strong[Position];], [stocke le rectangle de position du graphique.], [Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies \[left bottom width height\].], 
  [#strong[PositionConstraint];], [choisit le rectangle préserve pendant la disposition.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'outerposition', 'innerposition'.], 
  [#strong[Selected];], [marque l'objet comme sélectionne ou non.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SelectionHighlight];], [contrôle l'affichage des poignées de sélection.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Shape];], [définit l'enveloppe de placement des mots.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'oval', 'rectangle'.], 
  [#strong[SizeData];], [définit les poids numériques utilisés pour dimensionner les mots.], [Type: vecteur numérique réel. Valeurs prises en charge: valeurs numériques finies.], 
  [#strong[SizeVariable];], [stocke la variable de table utilisée pour les tailles des mots.], [Type: texte. Valeurs prises en charge: \[\] ou nom d'une variable de la table source.], 
  [#strong[SizePower];], [définit l'exposant utilisé pour convertir les poids en tailles de police.], [Type: scalaire numérique fini. Valeurs prises en charge: valeurs scalaires positives.], 
  [#strong[SourceTable];], [stocke la table utilisée pour créer le graphique.], [Type: table ou valeur vide. Valeurs prises en charge: \[\] ou table fournie à wordcloud.], 
  [#strong[Tag];], [stocke un texte utilisateur pour identifier l'objet.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[Title];], [définit le texte du titre du graphique.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[TitleFontName];], [définit la famille de police utilisée pour afficher le titre.], [Type: texte. Valeurs prises en charge: nom de police installée comme vecteur de caractères ou string scalaire.], 
  [#strong[Type];], [identifie le type de l'objet graphique.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'wordcloud'.], 
  [#strong[Units];], [définit les unités des propriétés de position.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'normalized', 'pixels', 'inches', 'centimeters', 'points', 'characters'.], 
  [#strong[UserData];], [stocke des données utilisateur sur l'objet.], [Type: valeur Nelson quelconque. Valeurs prises en charge: toute valeur.], 
  [#strong[Visible];], [affiche ou masque l'objet.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[WordData];], [définit les mots affichés par le graphique.], [Type: vecteur string ou vecteur cellule de lignes de caractères. Valeurs prises en charge: textes non vides.], 
  [#strong[WordVariable];], [stocke la variable de table utilisée pour les mots affichés.], [Type: texte. Valeurs prises en charge: \[\] ou nom d'une variable de la table source.], 
)

== Exemple

Inspecter les propriétés de wordcloud.

``````matlab
h = wordcloud({'alpha','beta'}, [5 3]);
props = properties(h)
``````


== Voir aussi

#nlink(<graphics:1_plots.4_data_distribution_plots.wordcloud>)[wordcloud];, #nlink(<handle:properties>)[properties];.
