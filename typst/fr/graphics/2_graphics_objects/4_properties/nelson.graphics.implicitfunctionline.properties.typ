#import "../../nelson_help.typ": *

= implicitfunctionline properties <graphics:2_graphics_objects.4_properties.nelson.graphics.implicitfunctionline.properties>

Propriétés de l'objet graphique implicitfunctionline.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[implicitfunctionline];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation utilisées par l'inspection graphique.], [Type: objet annotation graphique ou handle vide. Valeurs prises en charge: handle d'annotation ou handle vide.], 
  [#strong[BeingDeleted];], [indique l'état de suppression de l'objet.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle la file des callbacks pendant l'exécution d'un autre callback.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute quand l'objet reçoit un événement bouton souris.], [Type: valeur de callback. Valeurs prises en charge: \[\], fonction handle, vecteur de caractères, string scalaire ou cellule de callback.], 
  [#strong[Children];], [stocke les handles graphiques enfants.], [Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[Clipping];], [contrôle le rognage dans les axes parents.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Color];], [définit la couleur de la courbe implicite.], [Type: triplet RGB ou nom de couleur. Valeurs prises en charge: triplet RGB, nom court de couleur ou nom long de couleur.], 
  [#strong[ColorMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' préserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ContextMenu];], [attache un menu contextuel a l'objet.], [Type: handle graphique scalaire. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[ContourMatrix];], [stocke les données de segments de contour générées.], [Type: matrice numérique. Valeurs prises en charge: \[\] ou matrice de contour.], 
  [#strong[CreateFcn];], [s'exécute à la création de l'objet.], [Type: valeur de callback. Valeurs prises en charge: \[\], fonction handle, vecteur de caractères, string scalaire ou cellule de callback.], 
  [#strong[DataTipTemplate];], [met à jour le contenu des infobulles de données.], [Type: objet modèle d'infobulle ou handle vide. Valeurs prises en charge: handle de modèle d'infobulle ou handle vide.], 
  [#strong[DeleteFcn];], [s'exécute à la suppression de l'objet.], [Type: valeur de callback. Valeurs prises en charge: \[\], fonction handle, vecteur de caractères, string scalaire ou cellule de callback.], 
  [#strong[DisplayName];], [définit le libellé utilisé par les légendes et l'identification d'objet.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire.], 
  [#strong[EdgeAlpha];], [définit la transparence de ligne de contour interne.], [Type: scalaire numérique. Valeurs prises en charge: valeurs dans \[0, 1\].], 
  [#strong[EdgeColor];], [définit la couleur de ligne de contour interne.], [Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'.], 
  [#strong[FaceAlpha];], [définit la transparence de contour rempli interne.], [Type: scalaire numérique ou valeur texte. Valeurs prises en charge: valeurs dans \[0, 1\], 'flat' ou 'interp'.], 
  [#strong[FaceColor];], [définit la couleur de contour rempli interne.], [Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'.], 
  [#strong[Fill];], [contrôle le remplissage de contour interne.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[Floating];], [contrôle si les contours utilisent leur niveau comme coordonnée z.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[Function];], [définit la fonction échantillonnée pour générer la courbe implicite.], [Type: fonction handle. Valeurs prises en charge: fonction handle scalaire avec deux entrées.], 
  [#strong[HandleVisibility];], [contrôle la découverte du handle.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[HitTest];], [contrôle si l'objet peut recevoir des événements pointeur.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Interruptible];], [contrôle si les callbacks peuvent être interrompus.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[LabelColor];], [définit la couleur des libellés de contour internes.], [Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'.], 
  [#strong[LabelFormat];], [définit le format des libellés de contour internes.], [Type: valeur texte ou fonction handle. Valeurs prises en charge: texte de format, string scalaire ou fonction handle.], 
  [#strong[LabelSpacing];], [définit l'espacement entre les libellés de contour internes.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies non négatives.], 
  [#strong[LevelList];], [stocke le niveau zéro implicite utilisé pour le dessin.], [Type: vecteur numérique. Valeurs prises en charge: niveaux réels finis.], 
  [#strong[LevelListMode];], [stocke le mode automatique ou manuel des niveaux de contour internes.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[LevelStep];], [définit l'espacement des niveaux de contour internes.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives.], 
  [#strong[LevelStepMode];], [stocke le mode automatique ou manuel de l'espacement de niveaux interne.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[LineColor];], [définit la couleur de ligne de contour interne.], [Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'.], 
  [#strong[LineStyle];], [définit le style de ligne de la courbe implicite.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.' ou 'none'.], 
  [#strong[LineStyleMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' préserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[LineWidth];], [définit la largeur de ligne de la courbe implicite.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives.], 
  [#strong[Marker];], [définit le marqueur de la courbe implicite.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de marqueurs comme 'none', 'o', '+', '\*', '.', 'x', 'square' ou 'diamond'.], 
  [#strong[MarkerEdgeColor];], [définit la couleur de bord du marqueur.], [Type: triplet RGB ou nom de couleur. Valeurs prises en charge: 'auto', 'none', triplet RGB ou nom de couleur.], 
  [#strong[MarkerFaceColor];], [définit la couleur de remplissage du marqueur.], [Type: triplet RGB ou nom de couleur. Valeurs prises en charge: 'auto', 'none', triplet RGB ou nom de couleur.], 
  [#strong[MarkerMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' préserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[MarkerSize];], [définit la taille du marqueur.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives.], 
  [#strong[MeshDensity];], [définit le nombre de points d'échantillonnage dans chaque direction.], [Type: entier positif scalaire. Valeurs prises en charge: entiers supérieurs à un.], 
  [#strong[Parent];], [définit les axes parents.], [Type: handle graphique scalaire. Valeurs prises en charge: handle d'axes.], 
  [#strong[PickableParts];], [contrôle quelles parties peuvent recevoir les événements pointeur.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[Selected];], [définit l'état de sélection de l'objet.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[SelectionHighlight];], [contrôle la mise en évidence de sélection.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SeriesIndex];], [stocke l'ordre de série.], [Type: entier scalaire. Valeurs prises en charge: valeur entière finie.], 
  [#strong[ShowText];], [contrôle l'affichage des libellés de contour internes.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[SourceTable];], [lie les données de l'objet a une table; les propriétés de variables sélectionnent les colonnes.], [Type: table. Valeurs prises en charge: table vide ou table fournissant les variables liées.], 
  [#strong[Tag];], [stocke un texte utilisateur pour identifier l'objet.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire.], 
  [#strong[TextList];], [définit les niveaux de contour internes qui reçoivent des libellés.], [Type: vecteur numérique. Valeurs prises en charge: niveaux réels finis.], 
  [#strong[TextListMode];], [stocke le mode automatique ou manuel des niveaux internes étiquetés.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[TextStep];], [définit l'espacement entre les niveaux de contour internes étiquetés.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives.], 
  [#strong[TextStepMode];], [stocke le mode automatique ou manuel de l'espacement des libellés internes.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[Type];], [indique le type d'objet graphique.], [Type: texte en lecture seule. Valeurs prises en charge: 'implicitfunctionline'.], 
  [#strong[UserData];], [stocke des données utilisateur sur l'objet.], [Type: toute valeur Nelson. Valeurs prises en charge: toute valeur.], 
  [#strong[Visible];], [contrôle la visibilité de l'objet.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[XData];], [stocke les coordonnées x échantillonnées.], [Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec YData et ZData.], 
  [#strong[XDataMode];], [stocke le mode automatique ou manuel des données x.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[XDataSource];], [stocke l'expression source des données x.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire.], 
  [#strong[XRange];], [définit l'intervalle x échantillonne.], [Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes.], 
  [#strong[XRangeMode];], [sélectionne le mode automatique ou manuel des limites x.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[XVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[YData];], [stocke les coordonnées y échantillonnées.], [Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et ZData.], 
  [#strong[YDataMode];], [stocke le mode automatique ou manuel des données y.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YDataSource];], [stocke l'expression source des données y.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire.], 
  [#strong[YRange];], [définit l'intervalle y échantillonne.], [Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes.], 
  [#strong[YRangeMode];], [sélectionne le mode automatique ou manuel des limites y.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[ZData];], [stocke les valeurs de fonction échantillonnées.], [Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et YData.], 
  [#strong[ZDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ZDataSource];], [stocke l'expression source des données z.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire.], 
  [#strong[ZLocation];], [définit le plan z utilise pour dessiner le contour interne.], [Type: scalaire numérique ou valeur texte. Valeurs prises en charge: scalaire fini, 'zmin' ou 'zmax'.], 
  [#strong[ZVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
)

== Exemple

Inspecter les propriétés de ligne implicite.

``````matlab
h = fimplicit(@(x, y) x.^2 + y.^2 - 1);
names = properties(h);
``````


== Voir aussi

#nlink(<graphics:1_plots.7_surfaces_volumes_polygons.fimplicit>)[fimplicit];, #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.functioncontour.properties>)[proprietes de functioncontour];.
