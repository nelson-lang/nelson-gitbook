# functioncontour properties

Propriétés de l'objet graphique functioncontour.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>functioncontour</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Annotation** | met à jour les métadonnées d'annotation. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: handle d'annotation ou handle vide. | 
| **BeingDeleted** | indique l'état de suppression. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle la file d'attente des callbacks. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute lors d'un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Children** | stocke les handles graphiques enfants. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Clipping** | contrôle le rognage par les axes parents. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **ContextMenu** | attache un menu contextuel. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **ContourMatrix** | stocke les segments de contour générés. | Type: matrice numérique. Valeurs prises en charge: [] ou matrice de contour. | 
| **CreateFcn** | s'exécute lors de la création. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DataTipTemplate** | met à jour le contenu des data tips. | Type: data tip template object ou handle vide. Valeurs prises en charge: handle de data tip template ou handle vide. | 
| **DeleteFcn** | s'exécute lors de la suppression. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DisplayName** | définit le libellé utilisé par les légendes. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire. | 
| **EdgeAlpha** | définit la transparence des lignes de contour. | Type: scalaire numérique. Valeurs prises en charge: valeurs dans [0, 1]. | 
| **EdgeColor** | définit la couleur interne des lignes. | Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'. | 
| **FaceAlpha** | définit la transparence du remplissage. | Type: scalaire numérique ou valeur texte. Valeurs prises en charge: valeurs dans [0, 1], 'flat' ou 'interp'. | 
| **FaceColor** | définit la couleur du remplissage. | Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'. | 
| **Fill** | contrôle le remplissage entre niveaux. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Floating** | contrôle l'utilisation des niveaux comme coordonnée z. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Function** | définit la fonction échantillonnée. | Type: handle de fonction. Valeurs prises en charge: handle scalaire a deux entrées. | 
| **HandleVisibility** | contrôle la découverte du handle. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | contrôle la réception des événements pointeur. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Interruptible** | contrôle l'interruption des callbacks. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LabelColor** | définit la couleur des libellés. | Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'. | 
| **LabelFormat** | définit le format des libellés. | Type: valeur texte ou handle de fonction. Valeurs prises en charge: texte de format, chaîne scalaire ou handle de fonction. | 
| **LabelSpacing** | définit l'espacement des libellés. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies non négatives. | 
| **LevelList** | définit les niveaux de contour. | Type: vecteur numérique. Valeurs prises en charge: valeurs de niveaux réelles finies. | 
| **LevelListMode** | sélectionne les niveaux automatiques ou manuels. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **LevelStep** | définit l'espacement entre niveaux générés. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives. | 
| **LevelStepMode** | sélectionne l'espacement automatique ou manuel. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **LineColor** | définit la couleur des lignes de contour. | Type: valeur couleur. Valeurs prises en charge: triplet RGB, nom de couleur court ou long, 'flat', 'interp' ou 'none'. | 
| **LineStyle** | définit le style des lignes. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.' ou 'none'. | 
| **LineWidth** | définit l'épaisseur des lignes. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives. | 
| **MeshDensity** | définit le nombre de points echantillonnes par direction. | Type: scalaire entier positif. Valeurs prises en charge: entiers supérieurs à un. | 
| **Parent** | définit les axes parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle d'axes. | 
| **PickableParts** | contrôle les parties recevant les événements pointeur. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Selected** | définit l'état de sélection. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **SelectionHighlight** | contrôle la surbrillance de sélection. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **ShowText** | contrôle l'affichage des libellés. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Tag** | stocke un texte utilisateur d'identification. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire. | 
| **TextList** | définit les niveaux qui reçoivent des libellés. | Type: vecteur numérique. Valeurs prises en charge: valeurs de niveaux réelles finies. | 
| **TextListMode** | sélectionne les niveaux libellés automatiques ou manuels. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **TextStep** | définit l'espacement des niveaux libellés. | Type: scalaire numérique. Valeurs prises en charge: valeurs finies positives. | 
| **TextStepMode** | sélectionne l'espacement automatique ou manuel des libellés. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Type** | indique le type d'objet graphique. | Type: texte en lecture seule. Valeurs prises en charge: 'functioncontour'. | 
| **UserData** | stocke des données utilisateur. | Type: any Nelson value. Valeurs prises en charge: toute valeur. | 
| **Visible** | contrôle la visibilité. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **XData** | stocke les coordonnées x échantillonnées. | Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec YData et ZData. | 
| **XDataMode** | sélectionne les données x automatiques ou manuelles. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **XDataSource** | stocke l'expression source des données x. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire. | 
| **XRange** | définit l'intervalle x échantillonne. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes. | 
| **XRangeMode** | sélectionne les limites x automatiques ou manuelles. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YData** | stocke les coordonnées y échantillonnées. | Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et ZData. | 
| **YDataMode** | sélectionne les données y automatiques ou manuelles. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YDataSource** | stocke l'expression source des données y. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire. | 
| **YRange** | définit l'intervalle y échantillonne. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: limites finies croissantes. | 
| **YRangeMode** | sélectionne les limites y automatiques ou manuelles. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ZData** | stocke les valeurs de fonction échantillonnées. | Type: matrice numérique. Valeurs prises en charge: matrice numérique réelle compatible avec XData et YData. | 
| **ZDataSource** | stocke l'expression source des données z. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire. | 
| **ZLocation** | définit le plan z utilise pour tracer les contours. | Type: scalaire numérique ou valeur texte. Valeurs prises en charge: scalaire fini, 'zmin' ou 'zmax'. | 



## 💡 Exemple

Inspecter les propriétés d'un contour de fonction.

```matlab
h = fcontour(@(x, y) x.^2 - y.^2);
names = properties(h);
```


## 🔗 Voir aussi

[fcontour](../../../graphics/1_plots/3_contour_plots/fcontour.md), [proprietes de contour](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.contour.properties.md).