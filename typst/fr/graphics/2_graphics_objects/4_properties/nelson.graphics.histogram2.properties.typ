#import "../../nelson_help.typ": *

= histogram2 properties <graphics:2_graphics_objects.4_properties.nelson.graphics.histogram2.properties>

Propriétés de l'objet graphique histogram2.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[histogram2];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation utilisées par les outils interactifs et l'inspection d'objet.], [Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation associée à l'objet graphique, ou handle graphique vide si aucune annotation n'est attachée.], 
  [#strong[BeingDeleted];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BinCounts];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[BinCountsMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[BinMethod];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'scott', 'fd', 'sturges', 'integers'.], 
  [#strong[BinWidth];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[BusyAction];], [contrôle si un callback interrompant est mis en file ou annule.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute quand l'objet reçoit un événement bouton souris.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[Children];], [les opérations de parentage mettent le vecteur à jour.], [Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[ContextMenu];], [attache le menu utilisé par les actions de clic contextuel.], [Type: graphics object handle scalar. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[CreateFcn];], [s'exécute lors de la création de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[Data];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[DataTipTemplate];], [met à jour le contenu utilisé par les bulles de données interactives.], [Type: objet modèle de bulle de données ou handle vide. Valeurs prises en charge: objet modèle de bulle de données possédé par l'objet graphique, ou handle graphique vide si les bulles ne sont pas configurées.], 
  [#strong[DeleteFcn];], [s'exécute lors de la suppression de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[DisplayName];], [met à jour le libellé utilisé par les entrées de légende et l'identification de l'objet.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire.], 
  [#strong[DisplayStyle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'bar', 'stairs', 'tile', 'line'.], 
  [#strong[EdgeAlpha];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans \[0,1\]; les tableaux doivent correspondre aux données rendues associées.], 
  [#strong[EdgeColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value or color mode keyword. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'none', 'flat', 'interp'.], 
  [#strong[FaceAlpha];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans \[0,1\]; les tableaux doivent correspondre aux données rendues associées.], 
  [#strong[FaceColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value or color mode keyword. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'none', 'flat', 'interp'.], 
  [#strong[FaceLighting];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'flat', 'lit'. Seule la valeur 'none' est validé lorsque DisplayStyle vaut 'tile'.], 
  [#strong[HandleVisibility];], [contrôle si les fonctions de recherche de handles peuvent trouver l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[HitTest];], [inclut ou exclut l'objet des tests de sélection souris.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Interruptible];], [contrôle si un callback en cours peut être interrompu.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[LineStyle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'.], 
  [#strong[LineWidth];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0.], 
  [#strong[Normalization];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'count', 'probability', 'pdf', 'cdf', 'countdensity'.], 
  [#strong[NumBins];], [met à jour l'état stocké de l'objet.], [Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété.], 
  [#strong[Parent];], [change le parent et met à jour Children sur les anciens et nouveaux parents.], [Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet.], 
  [#strong[PickableParts];], [choisit quelles parties visibles ou invisibles peuvent recevoir les clics.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[Selected];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SelectionHighlight];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SeriesIndex];], [met à jour l'état stocké de l'objet.], [Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété.], 
  [#strong[ShowEmptyBins];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[Tag];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet.], 
  [#strong[Type];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'.], 
  [#strong[UserData];], [met à jour l'état stocké de l'objet.], [Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: \[\], tableaux numériques, texte, cellules, structures ou handles.], 
  [#strong[Values];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[Visible];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[XBinEdges];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: \[\] ou vecteur numérique fini, normalement croissant.], 
  [#strong[XBinLimits];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: deux valeurs finies croissantes \[min max\].], 
  [#strong[XBinLimitsMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YBinEdges];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: \[\] ou vecteur numérique fini, normalement croissant.], 
  [#strong[YBinLimits];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: deux valeurs finies croissantes \[min max\].], 
  [#strong[YBinLimitsMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
)

== Exemple

Créer l'objet graphique et lister ses propriétés.

``````matlab
f = figure('Visible', 'off');
ax = axes('Parent', f);
h = histogram2(ax, [1 1 2 3], [1 2 2 3]);
names = properties(h);
close(f)
``````


== Voir aussi

#nlink(<graphics:1_plots.4_data_distribution_plots.histogram2>)[histogram2];, #nlink(<handle:properties>)[properties];, #nlink(<handle:get>)[get];, #nlink(<handle:set>)[set];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [--], [Page de propriétés ajoutée.],
)

// Auteur: Allan CORNET
