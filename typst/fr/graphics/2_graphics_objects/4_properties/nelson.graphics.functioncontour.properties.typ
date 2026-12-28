#import "../../nelson_help.typ": *

= functioncontour properties <graphics:2_graphics_objects.4_properties.nelson.graphics.functioncontour.properties>

Propriétés de l'objet graphique functioncontour.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[functioncontour];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation.], [Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: handle d'annotation ou handle vide.], 
  [#strong[BeingDeleted];], [indique l'état de suppression.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle la file d'attente des callbacks.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute lors d'un événement bouton souris.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[Children];], [stocke les handles graphiques enfants.], [Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[Clipping];], [contrôle le rognage par les axes parents.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[ContextMenu];], [attache un menu contextuel.], [Type: graphics object handle scalar. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[ContourMatrix];], [stocke les segments de contour générés.], [Type: matrice numérique. Valeurs prises en charge: \[\] ou matrice de contour.], 
  [#strong[CreateFcn];], [s'exécute lors de la création.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[DataTipTemplate];], [met à jour le contenu des data tips.], [Type: data tip template object ou handle vide. Valeurs prises en charge: handle de data tip template ou handle vide.], 
  [#strong[DeleteFcn];], [s'exécute lors de la suppression.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[DisplayName];], [définit le libellé utilisé par les légendes.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire.], 
  [#strong[EdgeAlpha];], [définit la transparence des lignes de contour.], [Type: scalaire numérique. Valeurs prises en charge: valeurs dans \[0, 1\].], 
  [#strong[EdgeColor];], [définit la couleur interne des lignes.], [Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'.], 
  [#strong[FaceAlpha];], [définit la transparence du remplissage.], [Type: scalaire numérique ou valeur texte. Valeurs prises en charge: valeurs dans \[0, 1\], 'flat' ou 'interp'.], 
  [#strong[FaceColor];], [définit la couleur du remplissage.], [Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'.], 
  [#strong[Fill];], [contrôle le remplissage entre niveaux.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[Floating];], [contrôle l'utilisation des niveaux comme coordonnée z.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[Function];], [définit la fonction échantillonnée.], [Type: handle de fonction. Valeurs prises en charge: handle scalaire a deux entrées.], 
  [#strong[HandleVisibility];], [contrôle la découverte du handle.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[HitTest];], [contrôle la réception des événements pointeur.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Interruptible];], [contrôle l'interruption des callbacks.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[LabelColor];], [définit la couleur des libellés.], [Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'.], 
  [#strong[LabelFormat];], [définit le format des libellés.], [Type: valeur texte ou handle de fonction. Valeurs prises en charge: texte de format, chaîne scalaire ou handle de fonction.], 
  [#strong[LabelSpacing];], [définit l'espacement des libellés.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies non négatives.], 
  [#strong[LevelList];], [définit les niveaux de contour.], [Type: vecteur numérique. Valeurs prises en charge: valeurs de niveaux réelles finies.], 
  [#strong[LevelListMode];], [sélectionne les niveaux automatiques ou manuels.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[LevelStep];], [définit l'espacement entre niveaux générés.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives.], 
  [#strong[LevelStepMode];], [sélectionne l'espacement automatique ou manuel.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[LineColor];], [définit la couleur des lignes de contour.], [Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'.], 
  [#strong[LineStyle];], [définit le style des lignes.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.' ou 'none'.], 
  [#strong[LineWidth];], [définit l'épaisseur des lignes.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives.], 
  [#strong[MeshDensity];], [définit le nombre de points echantillonnes par direction.], [Type: scalaire entier positif. Valeurs prises en charge: entiers supérieurs à un.], 
  [#strong[Parent];], [définit les axes parents.], [Type: graphics object handle scalar. Valeurs prises en charge: handle d'axes.], 
  [#strong[PickableParts];], [contrôle les parties recevant les événements pointeur.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[Selected];], [définit l'état de sélection.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[SelectionHighlight];], [contrôle la surbrillance de sélection.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[ShowText];], [contrôle l'affichage des libellés.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[Tag];], [stocke un texte utilisateur d'identification.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire.], 
  [#strong[TextList];], [définit les niveaux qui reçoivent des libellés.], [Type: vecteur numérique. Valeurs prises en charge: valeurs de niveaux réelles finies.], 
  [#strong[TextListMode];], [sélectionne les niveaux libellés automatiques ou manuels.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[TextStep];], [définit l'espacement des niveaux libellés.], [Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives.], 
  [#strong[TextStepMode];], [sélectionne l'espacement automatique ou manuel des libellés.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[Type];], [indique le type d'objet graphique.], [Type: texte en lecture seule. Valeurs prises en charge: 'functioncontour'.], 
  [#strong[UserData];], [stocke des données utilisateur.], [Type: any Nelson value. Valeurs prises en charge: toute valeur.], 
  [#strong[Visible];], [contrôle la visibilité.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[XData];], [stocke les coordonnées x échantillonnées.], [Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec YData et ZData.], 
  [#strong[XDataMode];], [sélectionne les données x automatiques ou manuelles.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[XDataSource];], [stocke l'expression source des données x.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire.], 
  [#strong[XRange];], [définit l'intervalle x échantillonne.], [Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes.], 
  [#strong[XRangeMode];], [sélectionne les limites x automatiques ou manuelles.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YData];], [stocke les coordonnées y échantillonnées.], [Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et ZData.], 
  [#strong[YDataMode];], [sélectionne les données y automatiques ou manuelles.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YDataSource];], [stocke l'expression source des données y.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire.], 
  [#strong[YRange];], [définit l'intervalle y échantillonne.], [Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes.], 
  [#strong[YRangeMode];], [sélectionne les limites y automatiques ou manuelles.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ZData];], [stocke les valeurs de fonction échantillonnées.], [Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et YData.], 
  [#strong[ZDataSource];], [stocke l'expression source des données z.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire.], 
  [#strong[ZLocation];], [définit le plan z utilise pour tracer les contours.], [Type: scalaire numérique ou valeur texte. Valeurs prises en charge: scalaire fini, 'zmin' ou 'zmax'.], 
)

== Exemple

Inspecter les propriétés d'un contour de fonction.

``````matlab
h = fcontour(@(x, y) x.^2 - y.^2);
names = properties(h);
``````


== Voir aussi

#nlink(<graphics:1_plots.3_contour_plots.fcontour>)[fcontour];, #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.contour.properties>)[proprietes de contour];.
