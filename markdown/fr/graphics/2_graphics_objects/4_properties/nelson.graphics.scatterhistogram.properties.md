# scatterhistogram properties

Propriétés de l'objet graphique scatterhistogram.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>scatterhistogram</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Annotation** | stocke les métadonnées d'annotation pour les outils graphiques. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation ou handle graphique vide. | 
| **BeingDeleted** | indique si une suppression est en cours. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BinWidths** | stocke les largeurs de classes des histogrammes. | Type: vecteur ligne numérique. Valeurs prises en charge: deux valeurs finies positives [xWidth yWidth]. | 
| **BusyAction** | contrôle la mise en file des callbacks pendant l'exécution d'un autre callback. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand le graphique reçoit un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Children** | liste les enfants graphiques appartenant au graphique. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Color** | définit la couleur des marqueurs du nuage. | Type: triplet RGB ou nom de couleur. Valeurs prises en charge: vecteur numérique 1-by-3 ou nom de couleur comme 'r', 'g' ou 'blue'. | 
| **ContextMenu** | attache un menu contextuel au graphique. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute lors de la création du graphique. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DeleteFcn** | s'exécute lors de la suppression du graphique. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DisplayName** | définit le libellé utilisé par les outils de légende. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **FontName** | définit la famille de police du texte. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de polices installées ou ''. | 
| **FontSize** | définit la taille du texte. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs finies positives. | 
| **GroupData** | stocke les données de groupement. | Type: vecteur. Valeurs prises en charge: [] ou une valeur par point. | 
| **GroupVariable** | stocke la variable de table utilisée pour le groupement. | Type: texte, numérique ou sélecteur de table. Valeurs prises en charge: [] ou sélecteur de variable de la table source. | 
| **HandleVisibility** | contrôle la découverte du handle par les recherches graphiques. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HistogramDisplayStyle** | définit le style des histogrammes marginaux. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'bar', 'stairs'. | 
| **HitTest** | contrôle si le graphique répond aux clics souris. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **InnerPosition** | stocke le rectangle interne du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **Interruptible** | contrôle l'interruption des callbacks en cours. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Layout** | stocke les informations de placement dans une disposition en tuiles. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle d'options de layout. | 
| **LegendTitle** | définit le titre de la légende de groupes. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **LegendVisible** | contrôle l'affichage de la légende de groupes. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LineStyle** | définit le style de ligne du nuage. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **LineWidth** | définit la largeur de ligne du nuage. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs finies positives. | 
| **MarkerAlpha** | définit la transparence des marqueurs. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs de 0 a 1. | 
| **MarkerFilled** | contrôle si les marqueurs sont remplis. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **MarkerSize** | définit la taille des marqueurs. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs finies positives. | 
| **MarkerStyle** | définit le style des marqueurs. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'o', '+', '\*', '.', 'x', 'square' et autres symboles. | 
| **NumBins** | définit le nombre de classes dans les deux histogrammes marginaux. | Type: entier positif scalaire ou vecteur numérique à deux éléments. Valeurs prises en charge: entiers finis positifs. | 
| **OuterPosition** | stocke le rectangle externe du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **Parent** | stocke le parent graphique. | Type: graphics object handle scalar. Valeurs prises en charge: handle de figure. | 
| **PickableParts** | contrôle quelles parties visibles peuvent être sélectionnées. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Position** | stocke le rectangle de position du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **PositionConstraint** | choisit le rectangle de position conserve pendant la mise en page. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'outerposition', 'innerposition'. | 
| **ScatterPlotLocation** | définit l'emplacement du nuage dans le graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'southwest', 'southeast', 'northwest', 'northeast'. | 
| **ScatterPlotProportion** | définit la proportion de surface du nuage. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs de 0 a 1. | 
| **Selected** | contrôle l'état de sélection. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | contrôle l'affichage du surlignage de sélection. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SourceTable** | stocke la table utilisée pour créer le graphique. | Type: table ou valeur vide. Valeurs prises en charge: [] ou table fournie à scatterhistogram. | 
| **Tag** | stocke un texte défini par l'utilisateur. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **Title** | définit le titre du graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **Type** | identifie le type d'objet graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'scatterhistogram'. | 
| **Units** | définit les unités utilisées par les propriétés de position. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normalized', 'pixels', 'inches', 'centimeters', 'points', 'characters'. | 
| **UserData** | stocke les données utilisateur attachées au graphique. | Type: toute valeur Nelson. Valeurs prises en charge: toute valeur. | 
| **Visible** | contrôle la visibilité du graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **XData** | stocke les données x du nuage. | Type: vecteur numérique. Valeurs prises en charge: une valeur par point. | 
| **XHistogramDirection** | définit la direction de l'histogramme x. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'up', 'down'. | 
| **XLabel** | définit le libellé de l'axe x. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **XLimits** | stocke les limites de l'axe x. | Type: vecteur ligne numérique. Valeurs prises en charge: deux valeurs finies croissantes [min max]. | 
| **XVariable** | stocke la variable de table utilisée pour les données x. | Type: texte, numérique ou sélecteur de table. Valeurs prises en charge: [] ou sélecteur de variable de la table source. | 
| **YData** | stocke les données y du nuage. | Type: vecteur numérique. Valeurs prises en charge: une valeur par point. | 
| **YHistogramDirection** | définit la direction de l'histogramme y. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'left', 'right'. | 
| **YLabel** | définit le libellé de l'axe y. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **YLimits** | stocke les limites de l'axe y. | Type: vecteur ligne numérique. Valeurs prises en charge: deux valeurs finies croissantes [min max]. | 
| **YVariable** | stocke la variable de table utilisée pour les données y. | Type: texte, numérique ou sélecteur de table. Valeurs prises en charge: [] ou sélecteur de variable de la table source. | 



## 💡 Exemple

Inspecter les propriétés de scatterhistogram.

```matlab
h = scatterhistogram(1:6, [2 3 2 4 5 4]);
properties(h)
```


## 🔗 Voir aussi

[scatterhistogram](../../../graphics/1_plots/4_data_distribution_plots/scatterhistogram.md).