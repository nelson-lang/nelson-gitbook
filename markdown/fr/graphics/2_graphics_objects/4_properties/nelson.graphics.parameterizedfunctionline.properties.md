# parameterizedfunctionline properties

Propriétés de l'objet graphique parameterizedfunctionline.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>parameterizedfunctionline</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **AffectAutoLimits** | met à jour les limites automatiques des axes. | Type: vecteur numérique fini. Valeurs prises en charge: deux valeurs finies [min max]. | 
| **AlignVertexCenters** | met à jour le rendu au rafraîchissement. | Type: valeur on/off. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **Annotation** | met à jour les métadonnées d'annotation. | Type: objet d'annotation graphique. Valeurs prises en charge: handle d'annotation ou handle vide. | 
| **BeingDeleted** | indique l'état de suppression. | Type: chaîne scalaire. Valeurs prises en charge: 'off' ou 'on'. | 
| **BusyAction** | contrôle la mise en file des callbacks. | Type: chaîne scalaire. Valeurs prises en charge: 'queue' ou 'cancel'. | 
| **ButtonDownFcn** | s'exécute sur événement bouton souris. | Type: callback. Valeurs prises en charge: [], handle de fonction, texte ou cellule callback. | 
| **Children** | se met à jour avec le parentage. | Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Clipping** | contrôle le rognage aux limites des axes. | Type: chaîne scalaire. Valeurs prises en charge: 'on' ou 'off'. | 
| **Color** | modifie la couleur de ligne. | Type: valeur de couleur. Valeurs prises en charge: noms de couleurs, noms courts, triplet RGB, couleur hexadécimale ou 'none'. | 
| **ColorMode** | choisit la couleur automatique ou manuelle. | Type: chaîne scalaire. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **ContextMenu** | attache un menu contextuel. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute à la création de l'objet. | Type: callback. Valeurs prises en charge: [], handle de fonction, texte ou cellule callback. | 
| **DataTipTemplate** | met à jour le contenu des infobulles de données interactives. | Type: objet modèle d'infobulle ou valeur vide. Valeurs prises en charge: un objet modèle d'infobulle ou une valeur vide. | 
| **DeleteFcn** | s'exécute à la suppression de l'objet. | Type: callback. Valeurs prises en charge: [], handle de fonction, texte ou cellule callback. | 
| **DisplayName** | définit le libellé de légende. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire. | 
| **HandleVisibility** | contrôle la recherche de handles. | Type: chaîne scalaire. Valeurs prises en charge: 'on', 'off' ou 'callback'. | 
| **HitTest** | contrôle le test de sélection souris. | Type: chaîne scalaire. Valeurs prises en charge: 'on' ou 'off'. | 
| **Interruptible** | contrôle l'interruption des callbacks. | Type: chaîne scalaire. Valeurs prises en charge: 'on' ou 'off'. | 
| **LineJoin** | modifie les jonctions de segments. | Type: chaîne scalaire. Valeurs prises en charge: 'miter', 'round' ou 'chamfer'. | 
| **LineStyle** | modifie le style de ligne. | Type: chaîne scalaire. Valeurs prises en charge: '-', '--', ':', '-.' ou 'none'. | 
| **LineStyleMode** | choisit le style automatique ou manuel. | Type: chaîne scalaire. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **LineWidth** | modifie l'épaisseur de ligne. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **Marker** | modifie le symbole de marqueur. | Type: chaîne scalaire. Valeurs prises en charge: noms de marqueurs, caractères de marqueurs ou 'none'. | 
| **MarkerEdgeColor** | modifie la couleur de bord de marqueur. | Type: valeur de couleur. Valeurs prises en charge: couleurs, 'auto', 'none' ou 'flat'. | 
| **MarkerFaceColor** | modifie la couleur de face de marqueur. | Type: valeur de couleur. Valeurs prises en charge: couleurs, 'auto', 'none' ou 'flat'. | 
| **MarkerIndices** | sélectionne les points marques. | Type: vecteur d'entiers positifs. Valeurs prises en charge: indices des données tracées ou valeur vide. | 
| **MarkerMode** | choisit les marqueurs automatiques ou manuels. | Type: chaîne scalaire. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **MarkerSize** | modifie la taille de marqueur. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **MeshDensity** | contrôle la densité d'échantillonnage. | Type: entier positif scalaire. Valeurs prises en charge: entier supérieur à 1. | 
| **Parent** | change le parent de l'objet. | Type: handle graphique scalaire. Valeurs prises en charge: handle axes ou hggroup. | 
| **PickableParts** | sélectionne les parties cliquables. | Type: chaîne scalaire. Valeurs prises en charge: 'visible', 'all' ou 'none'. | 
| **RData** | met à jour les données radiales polaires. | Type: vecteur numérique. Valeurs prises en charge: [] ou données numériques finies/infinies. | 
| **RDataMode** | choisit les données radiales automatiques ou manuelles. | Type: chaîne scalaire. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **RDataSource** | stocke le texte source radial. | Type: valeur texte. Valeurs prises en charge: texte vide ou nom de variable. | 
| **RVariable** | stocke le texte de variable radiale. | Type: valeur texte. Valeurs prises en charge: texte vide ou nom de variable. | 
| **Selected** | modifie l'état de sélection. | Type: chaîne scalaire. Valeurs prises en charge: 'on' ou 'off'. | 
| **SelectionHighlight** | contrôle la surbrillance de sélection. | Type: chaîne scalaire. Valeurs prises en charge: 'on' ou 'off'. | 
| **SeriesIndex** | stocke l'ordre de série. | Type: entier scalaire. Valeurs prises en charge: valeur entière finie. | 
| **SourceTable** | lie les données de l'objet a une table; les propriétés de variables sélectionnent les colonnes. | Type: table. Valeurs prises en charge: table vide ou table fournissant les variables liées. | 
| **TRange** | définit l'intervalle d'échantillonnage du paramètre. | Type: vecteur ligne numérique à deux éléments. Valeurs prises en charge: intervalle fini croissant [tmin tmax]. | 
| **TRangeMode** | choisit la plage de paramètre automatique ou manuelle. | Type: chaîne scalaire. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **Tag** | stocke un identifiant d'objet. | Type: valeur texte. Valeurs prises en charge: texte vide ou texte identifiant. | 
| **ThetaData** | met à jour les données angulaires polaires. | Type: vecteur numérique. Valeurs prises en charge: [] ou données numériques finies/infinies. | 
| **ThetaDataMode** | choisit les données angulaires automatiques ou manuelles. | Type: chaîne scalaire. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **ThetaDataSource** | stocke le texte source angulaire. | Type: valeur texte. Valeurs prises en charge: texte vide ou nom de variable. | 
| **ThetaVariable** | stocke le texte de variable angulaire. | Type: valeur texte. Valeurs prises en charge: texte vide ou nom de variable. | 
| **Type** | indique le type d'objet. | Type: texte en lecture seule. Valeurs prises en charge: 'parameterizedfunctionline'. | 
| **UserData** | stocke des données utilisateur. | Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson. | 
| **Visible** | contrôle la visibilité. | Type: chaîne scalaire. Valeurs prises en charge: 'on' ou 'off'. | 
| **XData** | stocke les données x échantillonnées. | Type: vecteur numérique. Valeurs prises en charge: [] ou vecteur numérique ligne/colonne. | 
| **XDataMode** | choisit les données x automatiques ou manuelles. | Type: chaîne scalaire. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **XDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **XFunction** | stocke la fonction échantillonnée pour x. | Type: valeur fonction. Valeurs prises en charge: handle de fonction ou valeur vide. | 
| **XVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **YData** | stocke les données y échantillonnées. | Type: vecteur numérique. Valeurs prises en charge: [] ou vecteur numérique ligne/colonne. | 
| **YDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **YFunction** | stocke la fonction échantillonnée pour y. | Type: valeur fonction. Valeurs prises en charge: handle de fonction ou valeur vide. | 
| **YVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **ZData** | stocke les données z échantillonnées. | Type: vecteur numérique. Valeurs prises en charge: [] ou vecteur numérique ligne/colonne. | 
| **ZDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ZDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **ZFunction** | stocke la fonction échantillonnée pour z. | Type: valeur fonction. Valeurs prises en charge: handle de fonction ou valeur vide. | 
| **ZVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 



## 💡 Exemple

Inspecter les propriétés de parameterizedfunctionline.

```matlab
h = fplot(@cos, @sin); properties(h)
```


## 🔗 Voir aussi

[fplot](../../../graphics/1_plots/1_line_plots/fplot.md), [fplot3](../../../graphics/1_plots/1_line_plots/fplot3.md), [proprietes de functionline](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.functionline.properties.md).