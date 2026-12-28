# implicitfunctionline properties

Propriétés de l'objet graphique implicitfunctionline.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>implicitfunctionline</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Annotation** | met à jour les métadonnées d'annotation utilisées par l'inspection graphique. | Type: objet annotation graphique ou handle vide. Valeurs prises en charge: handle d'annotation ou handle vide. | 
| **BeingDeleted** | indique l'état de suppression de l'objet. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle la file des callbacks pendant l'exécution d'un autre callback. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement bouton souris. | Type: valeur de callback. Valeurs prises en charge: [], fonction handle, vecteur de caractères, string scalaire ou cellule de callback. | 
| **Children** | stocke les handles graphiques enfants. | Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Clipping** | contrôle le rognage dans les axes parents. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Color** | définit la couleur de la courbe implicite. | Type: triplet RGB ou nom de couleur. Valeurs prises en charge: triplet RGB, nom court de couleur ou nom long de couleur. | 
| **ColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' préserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ContextMenu** | attache un menu contextuel a l'objet. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **ContourMatrix** | stocke les données de segments de contour générées. | Type: matrice numérique. Valeurs prises en charge: [] ou matrice de contour. | 
| **CreateFcn** | s'exécute à la création de l'objet. | Type: valeur de callback. Valeurs prises en charge: [], fonction handle, vecteur de caractères, string scalaire ou cellule de callback. | 
| **DataTipTemplate** | met à jour le contenu des infobulles de données. | Type: objet modèle d'infobulle ou handle vide. Valeurs prises en charge: handle de modèle d'infobulle ou handle vide. | 
| **DeleteFcn** | s'exécute à la suppression de l'objet. | Type: valeur de callback. Valeurs prises en charge: [], fonction handle, vecteur de caractères, string scalaire ou cellule de callback. | 
| **DisplayName** | définit le libellé utilisé par les légendes et l'identification d'objet. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire. | 
| **EdgeAlpha** | définit la transparence de ligne de contour interne. | Type: scalaire numérique. Valeurs prises en charge: valeurs dans [0, 1]. | 
| **EdgeColor** | définit la couleur de ligne de contour interne. | Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'. | 
| **FaceAlpha** | définit la transparence de contour rempli interne. | Type: scalaire numérique ou valeur texte. Valeurs prises en charge: valeurs dans [0, 1], 'flat' ou 'interp'. | 
| **FaceColor** | définit la couleur de contour rempli interne. | Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'. | 
| **Fill** | contrôle le remplissage de contour interne. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Floating** | contrôle si les contours utilisent leur niveau comme coordonnée z. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Function** | définit la fonction échantillonnée pour générer la courbe implicite. | Type: fonction handle. Valeurs prises en charge: fonction handle scalaire avec deux entrées. | 
| **HandleVisibility** | contrôle la découverte du handle. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | contrôle si l'objet peut recevoir des événements pointeur. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Interruptible** | contrôle si les callbacks peuvent être interrompus. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LabelColor** | définit la couleur des libellés de contour internes. | Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'. | 
| **LabelFormat** | définit le format des libellés de contour internes. | Type: valeur texte ou fonction handle. Valeurs prises en charge: texte de format, string scalaire ou fonction handle. | 
| **LabelSpacing** | définit l'espacement entre les libellés de contour internes. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies non négatives. | 
| **LevelList** | stocke le niveau zéro implicite utilisé pour le dessin. | Type: vecteur numérique. Valeurs prises en charge: niveaux réels finis. | 
| **LevelListMode** | stocke le mode automatique ou manuel des niveaux de contour internes. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **LevelStep** | définit l'espacement des niveaux de contour internes. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives. | 
| **LevelStepMode** | stocke le mode automatique ou manuel de l'espacement de niveaux interne. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **LineColor** | définit la couleur de ligne de contour interne. | Type: valeur de couleur. Valeurs prises en charge: triplet RGB, nom court ou long de couleur, 'flat', 'interp' ou 'none'. | 
| **LineStyle** | définit le style de ligne de la courbe implicite. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.' ou 'none'. | 
| **LineStyleMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' préserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **LineWidth** | définit la largeur de ligne de la courbe implicite. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives. | 
| **Marker** | définit le marqueur de la courbe implicite. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de marqueurs comme 'none', 'o', '+', '\*', '.', 'x', 'square' ou 'diamond'. | 
| **MarkerEdgeColor** | définit la couleur de bord du marqueur. | Type: triplet RGB ou nom de couleur. Valeurs prises en charge: 'auto', 'none', triplet RGB ou nom de couleur. | 
| **MarkerFaceColor** | définit la couleur de remplissage du marqueur. | Type: triplet RGB ou nom de couleur. Valeurs prises en charge: 'auto', 'none', triplet RGB ou nom de couleur. | 
| **MarkerMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' préserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **MarkerSize** | définit la taille du marqueur. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives. | 
| **MeshDensity** | définit le nombre de points d'échantillonnage dans chaque direction. | Type: entier positif scalaire. Valeurs prises en charge: entiers supérieurs à un. | 
| **Parent** | définit les axes parents. | Type: handle graphique scalaire. Valeurs prises en charge: handle d'axes. | 
| **PickableParts** | contrôle quelles parties peuvent recevoir les événements pointeur. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Selected** | définit l'état de sélection de l'objet. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **SelectionHighlight** | contrôle la mise en évidence de sélection. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SeriesIndex** | stocke l'ordre de série. | Type: entier scalaire. Valeurs prises en charge: valeur entière finie. | 
| **ShowText** | contrôle l'affichage des libellés de contour internes. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **SourceTable** | lie les données de l'objet a une table; les propriétés de variables sélectionnent les colonnes. | Type: table. Valeurs prises en charge: table vide ou table fournissant les variables liées. | 
| **Tag** | stocke un texte utilisateur pour identifier l'objet. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire. | 
| **TextList** | définit les niveaux de contour internes qui reçoivent des libellés. | Type: vecteur numérique. Valeurs prises en charge: niveaux réels finis. | 
| **TextListMode** | stocke le mode automatique ou manuel des niveaux internes étiquetés. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **TextStep** | définit l'espacement entre les niveaux de contour internes étiquetés. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives. | 
| **TextStepMode** | stocke le mode automatique ou manuel de l'espacement des libellés internes. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Type** | indique le type d'objet graphique. | Type: texte en lecture seule. Valeurs prises en charge: 'implicitfunctionline'. | 
| **UserData** | stocke des données utilisateur sur l'objet. | Type: toute valeur Nelson. Valeurs prises en charge: toute valeur. | 
| **Visible** | contrôle la visibilité de l'objet. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **XData** | stocke les coordonnées x échantillonnées. | Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec YData et ZData. | 
| **XDataMode** | stocke le mode automatique ou manuel des données x. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **XDataSource** | stocke l'expression source des données x. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire. | 
| **XRange** | définit l'intervalle x échantillonne. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes. | 
| **XRangeMode** | sélectionne le mode automatique ou manuel des limites x. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **XVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **YData** | stocke les coordonnées y échantillonnées. | Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et ZData. | 
| **YDataMode** | stocke le mode automatique ou manuel des données y. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YDataSource** | stocke l'expression source des données y. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire. | 
| **YRange** | définit l'intervalle y échantillonne. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes. | 
| **YRangeMode** | sélectionne le mode automatique ou manuel des limites y. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **ZData** | stocke les valeurs de fonction échantillonnées. | Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et YData. | 
| **ZDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ZDataSource** | stocke l'expression source des données z. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou string scalaire. | 
| **ZLocation** | définit le plan z utilise pour dessiner le contour interne. | Type: scalaire numérique ou valeur texte. Valeurs prises en charge: scalaire fini, 'zmin' ou 'zmax'. | 
| **ZVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 



## 💡 Exemple

Inspecter les propriétés de ligne implicite.

```matlab
h = fimplicit(@(x, y) x.^2 + y.^2 - 1);
names = properties(h);
```


## 🔗 Voir aussi

[fimplicit](../../../graphics/1_plots/7_surfaces_volumes_polygons/fimplicit.md), [proprietes de functioncontour](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.functioncontour.properties.md).