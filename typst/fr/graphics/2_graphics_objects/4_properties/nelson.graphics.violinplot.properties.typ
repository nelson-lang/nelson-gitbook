#import "../../nelson_help.typ": *

= violinplot properties <graphics:2_graphics_objects.4_properties.nelson.graphics.violinplot.properties>

Propriétés de l'objet graphique violinplot.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[violinplot];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation utilisées par les outils interactifs.], [Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet annotation associé ou handle graphique vide.], 
  [#strong[BeingDeleted];], [Nelson calcule cette valeur pendant les opérations graphiques.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle si un callback interrompant est mis en file ou annule.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute quand l'objet reçoit un événement souris.], [Type: valeur de callback. Valeurs prises en charge: \[\], function handle, vecteur de caractères, string scalaire ou tableau de callback.], 
  [#strong[Children];], [les opérations de parentage mettent à jour ce vecteur.], [Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide.], 
  [#strong[Clipping];], [met à jour le rognage au prochain rafraîchissement graphique.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[ColorGroupLayout];], [contrôle comment les groupes de couleur partagent la largeur disponible.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'grouped', 'overlaid'.], 
  [#strong[ColorGroupWidth];], [définit la largeur normalisée utilisée pour les groupes de couleur.], [Type: scalaire numérique. Valeurs prises en charge: valeurs dans \[0,1\].], 
  [#strong[ColorGroupWidthMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ContextMenu];], [associe le menu utilisé par les actions de clic contextuel.], [Type: handle graphique scalaire. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[CreateFcn];], [s'exécute quand l'objet est créé.], [Type: valeur de callback. Valeurs prises en charge: \[\], function handle, vecteur de caractères, string scalaire ou tableau de callback.], 
  [#strong[DataTipTemplate];], [met à jour le contenu utilisé par les data tips interactifs.], [Type: objet data tip template ou handle vide. Valeurs prises en charge: objet data tip template de l'objet graphique ou handle graphique vide.], 
  [#strong[DeleteFcn];], [s'exécute quand l'objet est supprimé.], [Type: valeur de callback. Valeurs prises en charge: \[\], function handle, vecteur de caractères, string scalaire ou tableau de callback.], 
  [#strong[DensityDirection];], [sélectionne le cote de la position de groupe qui affiche la densité.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'both', 'positive', 'negative'.], 
  [#strong[DensityScale];], [sélectionne la règle de normalisation de densité.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'area', 'count', 'width'.], 
  [#strong[DensityValues];], [densité de chaque violon aux #strong[EvaluationPoints];, une colonne par violon. L'affecter passe #strong[DensityValuesMode]; a 'manual'; les valeurs sont alors tracées telles quelles.], [Type: matrice réelle a virgule flottante. Valeurs prises en charge: même taille que #strong[EvaluationPoints];.], 
  [#strong[DensityValuesMode];], ['auto' calcule #strong[DensityValues]; à partir des données; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[DensityWidth];], [définit la largeur maximale du violon en unités de données.], [Type: scalaire numérique fini. Valeurs prises en charge: scalaire fini positif.], 
  [#strong[DensityWidthMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[DisplayName];], [met à jour le libellé utilisé par les légendes et l'identification.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[EdgeColor];], [définit la couleur du contour et de la marque de médiane.], [Type: valeur de couleur ou mot-clé de mode couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans \[0,1\], couleur hexadécimale, 'none', 'flat' ou 'interp'.], 
  [#strong[EdgeColorMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[EvaluationPoints];], [valeurs ou la densité par noyau est évaluée, une colonne par violon. Par défaut, 100 points de min(y) - 3h a max(y) + 3h (h: largeur de bande). L'affecter passe #strong[EvaluationPointsMode]; a 'manual'.], [Type: matrice réelle a virgule flottante. Valeurs prises en charge: valeurs finies; un vecteur ligne est stocké en colonne.], 
  [#strong[EvaluationPointsMode];], ['auto' calcule #strong[EvaluationPoints]; à partir des données; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[FaceAlpha];], [définit la transparence du corps rempli.], [Type: scalaire numérique. Valeurs prises en charge: valeurs dans \[0,1\].], 
  [#strong[FaceColor];], [définit la couleur du corps rempli.], [Type: valeur de couleur ou mot-clé de mode couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans \[0,1\], couleur hexadécimale, 'none', 'flat' ou 'interp'.], 
  [#strong[FaceColorMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[HandleVisibility];], [contrôle si les fonctions de recherche de handles peuvent trouver l'objet.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[HitTest];], [inclut ou exclut l'objet du test de clic souris.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Interruptible];], [contrôle si un callback en cours peut être interrompu.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[LineStyle];], [définit le style de ligne du contour et de la marque de médiane.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: '-', '--', ':', '-.' ou 'none'.], 
  [#strong[LineWidth];], [définit la largeur de ligne du contour et de la marque de médiane.], [Type: scalaire numérique fini. Valeurs prises en charge: scalaire fini positif.], 
  [#strong[Orientation];], [choisit si les valeurs sont affichées verticalement ou horizontalement.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'vertical', 'horizontal'.], 
  [#strong[Parent];], [définit les axes qui possèdent l'objet.], [Type: handle graphique scalaire. Valeurs prises en charge: handle axes ou hggroup.], 
  [#strong[PickableParts];], [contrôle si les parties visibles ou toutes les parties peuvent être sélectionnées.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[Selected];], [marque l'objet comme sélectionne ou non.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SelectionHighlight];], [contrôle l'affichage des poignées de sélection.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SeriesIndex];], [stocke l'indice de série dans l'ordre des couleurs.], [Type: scalaire numérique positif. Valeurs prises en charge: scalaire fini positif.], 
  [#strong[SourceTable];], [stocke la table utilisée pour créer le graphique.], [Type: table ou valeur vide. Valeurs prises en charge: \[\] ou table fournie à violinplot.], 
  [#strong[Tag];], [stocke un texte utilisateur pour identifier l'objet.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[Type];], [identifie le type de l'objet graphique.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'violinplot'.], 
  [#strong[UserData];], [stocke des données utilisateur sur l'objet.], [Type: valeur Nelson quelconque. Valeurs prises en charge: toute valeur.], 
  [#strong[Visible];], [affiche ou masque l'objet.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[XData];], [définit les positions de groupe utilisées pour placer les violons.], [Type: vecteur numérique réel. Valeurs prises en charge: valeurs numériques finies; les valeurs non finies sont ignorées pour le dessin.], 
  [#strong[XDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[XVariable];], [stocke le nom de variable de table utilisé pour les données x.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
  [#strong[YData];], [définit les valeurs utilisées pour calculer la distribution.], [Type: vecteur numérique réel. Valeurs prises en charge: valeurs numériques finies; les valeurs non finies sont ignorées pour le dessin.], 
  [#strong[YDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YVariable];], [stocke le nom de variable de table utilisé pour les données y.], [Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire.], 
)

== Exemple

Inspecter les propriétés de violinplot.

``````matlab
h = violinplot([1 2 2 3]);
props = properties(h)
``````


== Voir aussi

#nlink(<graphics:1_plots.4_data_distribution_plots.violinplot>)[violinplot];, #nlink(<handle:properties>)[properties];.
