# compassplot properties

Propriétés de l'objet graphique compassplot.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>compassplot</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **AffectAutoLimits** | contrôle si l'objet contribue aux limites automatiques des axes. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **AlignVertexCenters** | met à jour l'alignement du rendu des lignes au prochain rafraîchissement. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Annotation** | met à jour les métadonnées d'annotation des outils graphiques. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation associé ou handle graphique vide. | 
| **BeingDeleted** | indique si une suppression est en cours. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle la mise en file des callbacks. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement souris. | Type: valeur de callback. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, string scalaire ou cellule de callback. | 
| **Children** | liste les primitives graphiques enfants de l'objet. | Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide. | 
| **Clipping** | contrôle le decoupage dans les axes parents. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Color** | définit la couleur des vecteurs. | Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1] ou couleur hexadécimale. | 
| **ColorMode** | choisit la sélection automatique ou manuelle de couleur. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ContextMenu** | associe le menu utilisé par les actions de clic contextuel. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute quand l'objet est créé. | Type: valeur de callback. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, string scalaire ou cellule de callback. | 
| **DataTipTemplate** | met à jour le contenu des infobulles de données interactives. | Type: objet modèle d'infobulle ou valeur vide. Valeurs prises en charge: un objet modèle d'infobulle ou une valeur vide. | 
| **DeleteFcn** | s'exécute quand l'objet est supprimé. | Type: valeur de callback. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, string scalaire ou cellule de callback. | 
| **DisplayName** | stocke le libellé utilisé par les légendes et l'identification. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **HandleVisibility** | contrôle la découverte du handle par les recherches graphiques. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | inclut ou exclut l'objet du test de clic souris. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Interruptible** | contrôle l'interruption des callbacks en cours. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LineJoin** | définit le style de jonction des segments connectés. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'miter', 'round', 'chamfer'. | 
| **LineStyle** | définit le style de ligne des vecteurs. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **LineStyleMode** | choisit le style de ligne automatique ou manuel. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **LineWidth** | définit l'épaisseur des lignes. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **Marker** | définit le symbole de marqueur. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: symboles comme 'none', 'o', '+', '\*', '.', 'x' et autres noms de marqueur. | 
| **MarkerEdgeColor** | définit la couleur du bord des marqueurs. | Type: valeur de couleur ou mot-clé de marqueur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1], couleur hexadécimale, 'auto', 'none' ou 'flat'. | 
| **MarkerFaceColor** | définit la couleur de remplissage des marqueurs. | Type: valeur de couleur ou mot-clé de marqueur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1], couleur hexadécimale, 'auto', 'none' ou 'flat'. | 
| **MarkerIndices** | sélectionne les points affichant des marqueurs. | Type: vecteur numérique. Valeurs prises en charge: indices entiers positifs ou valeur vide. | 
| **MarkerMode** | choisit le marqueur automatique ou manuel. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **MarkerSize** | définit la taille des marqueurs. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs scalaires positives finies. | 
| **Parent** | stocke les axes polaires parents. | Type: handle graphique scalaire. Valeurs prises en charge: handle polaraxes. | 
| **PickableParts** | contrôle les parties visibles selectionnables. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **RData** | stocke les données de rayon polaire. | Type: vecteur numérique. Valeurs prises en charge: valeurs réelles finies avec un élément par vecteur. | 
| **RDataMode** | choisit les données de rayon automatiques ou manuelles. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **RDataSource** | stocke le nom de variable d'espace de travail utilisé pour rafraîchir les rayons. | Type: texte. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail. | 
| **RVariable** | stocke la variable de table utilisée pour les rayons. | Type: texte. Valeurs prises en charge: texte vide ou nom de variable de la table source. | 
| **Selected** | contrôle l'état de sélection. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | contrôle l'affichage de la sélection. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SeriesIndex** | stocke l'indice de série dans l'ordre des couleurs. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs entières finies. | 
| **SourceTable** | stocke la table utilisée pour créer le graphique. | Type: table ou valeur vide. Valeurs prises en charge: [] ou table fournie à compassplot. | 
| **Tag** | stocke un texte utilisateur pour identifier l'objet. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **ThetaData** | stocke les angles polaires en radians. | Type: vecteur numérique. Valeurs prises en charge: valeurs réelles finies avec un élément par vecteur. | 
| **ThetaDataMode** | choisit les données d'angle automatiques ou manuelles. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ThetaDataSource** | stocke le nom de variable d'espace de travail utilisé pour rafraîchir les angles. | Type: texte. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail. | 
| **ThetaVariable** | stocke la variable de table utilisée pour les angles. | Type: texte. Valeurs prises en charge: texte vide ou nom de variable de la table source. | 
| **Type** | identifie le type de l'objet graphique. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'compassplot'. | 
| **UserData** | stocke les données utilisateur associées à l'objet. | Type: toute valeur Nelson. Valeurs prises en charge: toute valeur. | 
| **Visible** | contrôle la visibilité de l'objet. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **XData** | stocke les données cartésiennes internes en x. | Type: vecteur numérique. Valeurs prises en charge: [] ou données numériques gérées par l'objet. | 
| **XDataMode** | choisit les données cartésiennes x automatiques ou manuelles. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **XDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **XVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **YData** | stocke les données cartésiennes internes en y. | Type: vecteur numérique. Valeurs prises en charge: [] ou données numériques gérées par l'objet. | 
| **YDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **YVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **ZData** | stocke les données cartésiennes internes en z. | Type: vecteur numérique. Valeurs prises en charge: [] ou données numériques gérées par l'objet. | 
| **ZDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ZDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **ZVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 



## 💡 Exemple

Inspecter les propriétés de compassplot.

```matlab
h = compassplot([1 + 1i, 1 - 1i]);
props = properties(h)
```


## 🔗 Voir aussi

[compassplot](../../../graphics/1_plots/5_vector_fields/compassplot.md), [properties](../../../handle/properties.md).