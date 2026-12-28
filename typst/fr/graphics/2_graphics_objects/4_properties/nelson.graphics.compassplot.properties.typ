#import "../../nelson_help.typ": *

= compassplot properties <graphics:2_graphics_objects.4_properties.nelson.graphics.compassplot.properties>

Propriétés de l'objet graphique compassplot.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[compassplot];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[AffectAutoLimits];], [contrôle si l'objet contribue aux limites automatiques des axes.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[AlignVertexCenters];], [met à jour l'alignement du rendu des lignes au prochain rafraîchissement.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation des outils graphiques.], [Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation associé ou handle graphique vide.], 
  [#strong[BeingDeleted];], [indique si une suppression est en cours.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle la mise en file des callbacks.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute quand l'objet reçoit un événement souris.], [Type: valeur de callback. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, string scalaire ou cellule de callback.], 
  [#strong[Children];], [liste les primitives graphiques enfants de l'objet.], [Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide.], 
  [#strong[Clipping];], [contrôle le decoupage dans les axes parents.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Color];], [définit la couleur des vecteurs.], [Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans \[0,1\] ou couleur hexadécimale.], 
  [#strong[ColorMode];], [choisit la sélection automatique ou manuelle de couleur.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ContextMenu];], [associe le menu utilisé par les actions de clic contextuel.], [Type: handle graphique scalaire. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[CreateFcn];], [s'exécute quand l'objet est créé.], [Type: valeur de callback. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, string scalaire ou cellule de callback.], 
  [#strong[DataTipTemplate];], [met à jour le contenu des infobulles de données interactives.], [Type: objet modèle d'infobulle ou valeur vide. Valeurs prises en charge: un objet modèle d'infobulle ou une valeur vide.], 
  [#strong[DeleteFcn];], [s'exécute quand l'objet est supprimé.], [Type: valeur de callback. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, string scalaire ou cellule de callback.], 
  [#strong[DisplayName];], [stocke le libellé utilisé par les légendes et l'identification.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[HandleVisibility];], [contrôle la découverte du handle par les recherches graphiques.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[HitTest];], [inclut ou exclut l'objet du test de clic souris.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Interruptible];], [contrôle l'interruption des callbacks en cours.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[LineJoin];], [définit le style de jonction des segments connectés.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'miter', 'round', 'chamfer'.], 
  [#strong[LineStyle];], [définit le style de ligne des vecteurs.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'.], 
  [#strong[LineStyleMode];], [choisit le style de ligne automatique ou manuel.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[LineWidth];], [définit l'épaisseur des lignes.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0.], 
  [#strong[Marker];], [définit le symbole de marqueur.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: symboles comme 'none', 'o', '+', '\*', '.', 'x' et autres noms de marqueur.], 
  [#strong[MarkerEdgeColor];], [définit la couleur du bord des marqueurs.], [Type: valeur de couleur ou mot-clé de marqueur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans \[0,1\], couleur hexadécimale, 'auto', 'none' ou 'flat'.], 
  [#strong[MarkerFaceColor];], [définit la couleur de remplissage des marqueurs.], [Type: valeur de couleur ou mot-clé de marqueur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans \[0,1\], couleur hexadécimale, 'auto', 'none' ou 'flat'.], 
  [#strong[MarkerIndices];], [sélectionne les points affichant des marqueurs.], [Type: vecteur numérique. Valeurs prises en charge: indices entiers positifs ou valeur vide.], 
  [#strong[MarkerMode];], [choisit le marqueur automatique ou manuel.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[MarkerSize];], [définit la taille des marqueurs.], [Type: scalaire numérique fini. Valeurs prises en charge: valeurs scalaires positives finies.], 
  [#strong[Parent];], [stocke les axes polaires parents.], [Type: handle graphique scalaire. Valeurs prises en charge: handle polaraxes.], 
  [#strong[PickableParts];], [contrôle les parties visibles selectionnables.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[RData];], [stocke les données de rayon polaire.], [Type: vecteur numérique. Valeurs prises en charge: valeurs réelles finies avec un élément par vecteur.], 
  [#strong[RDataMode];], [choisit les données de rayon automatiques ou manuelles.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[RDataSource];], [stocke le nom de variable d'espace de travail utilisé pour rafraîchir les rayons.], [Type: texte. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail.], 
  [#strong[RVariable];], [stocke la variable de table utilisée pour les rayons.], [Type: texte. Valeurs prises en charge: texte vide ou nom de variable de la table source.], 
  [#strong[Selected];], [contrôle l'état de sélection.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SelectionHighlight];], [contrôle l'affichage de la sélection.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SeriesIndex];], [stocke l'indice de série dans l'ordre des couleurs.], [Type: scalaire numérique fini. Valeurs prises en charge: valeurs entières finies.], 
  [#strong[SourceTable];], [stocke la table utilisée pour créer le graphique.], [Type: table ou valeur vide. Valeurs prises en charge: \[\] ou table fournie à compassplot.], 
  [#strong[Tag];], [stocke un texte utilisateur pour identifier l'objet.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[ThetaData];], [stocke les angles polaires en radians.], [Type: vecteur numérique. Valeurs prises en charge: valeurs réelles finies avec un élément par vecteur.], 
  [#strong[ThetaDataMode];], [choisit les données d'angle automatiques ou manuelles.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ThetaDataSource];], [stocke le nom de variable d'espace de travail utilisé pour rafraîchir les angles.], [Type: texte. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail.], 
  [#strong[ThetaVariable];], [stocke la variable de table utilisée pour les angles.], [Type: texte. Valeurs prises en charge: texte vide ou nom de variable de la table source.], 
  [#strong[Type];], [identifie le type de l'objet graphique.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'compassplot'.], 
  [#strong[UserData];], [stocke les données utilisateur associées à l'objet.], [Type: toute valeur Nelson. Valeurs prises en charge: toute valeur.], 
  [#strong[Visible];], [contrôle la visibilité de l'objet.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[XData];], [stocke les données cartésiennes internes en x.], [Type: vecteur numérique. Valeurs prises en charge: \[\] ou données numériques gérées par l'objet.], 
  [#strong[XDataMode];], [choisit les données cartésiennes x automatiques ou manuelles.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[XDataSource];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[XVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[YData];], [stocke les données cartésiennes internes en y.], [Type: vecteur numérique. Valeurs prises en charge: \[\] ou données numériques gérées par l'objet.], 
  [#strong[YDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YDataSource];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[YVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[ZData];], [stocke les données cartésiennes internes en z.], [Type: vecteur numérique. Valeurs prises en charge: \[\] ou données numériques gérées par l'objet.], 
  [#strong[ZDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ZDataSource];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[ZVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
)

== Exemple

Inspecter les propriétés de compassplot.

``````matlab
h = compassplot([1 + 1i, 1 - 1i]);
props = properties(h)
``````


== Voir aussi

#nlink(<graphics:1_plots.5_vector_fields.compassplot>)[compassplot];, #nlink(<handle:properties>)[properties];.
