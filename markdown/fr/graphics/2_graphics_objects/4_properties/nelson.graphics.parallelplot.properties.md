# parallelplot properties

Propriétés de l'objet graphique parallelplot.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>parallelplot</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Annotation** | stocke les métadonnées d'annotation des outils graphiques. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation ou handle graphique vide. | 
| **BeingDeleted** | indique si une suppression est en cours. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle la mise en file des callbacks. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute lors d'un clic souris sur le graphique. | Type: valeur de callback. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule de callback. | 
| **Children** | liste les primitives graphiques utilisées pour le rendu. | Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Color** | définit la couleur de ligne par défaut des données non groupées. | Type: triplet RGB ou nom de couleur. Valeurs prises en charge: vecteur RGB 1-par-3 ou nom tel que 'r', 'g' ou 'blue'. | 
| **ContextMenu** | associe un menu contextuel au graphique. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CoordinateData** | stocke les données numériques de coordonnées affichées. | Type: matrice numérique. Valeurs prises en charge: [] ou matrice numérique finie. | 
| **CoordinateLabel** | définit le texte du libellé des coordonnées. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **CoordinateTickLabels** | définit les libellés sous les axes de coordonnées. | Type: cellule de vecteurs de caractères ou vecteur de chaînes. Valeurs prises en charge: un libellé par coordonnée. | 
| **CoordinateVariables** | stocke les variables de table sélectionnées. | Type: cellule de vecteurs de caractères ou vecteur de chaînes. Valeurs prises en charge: [] ou noms de variables de la table source. | 
| **CreateFcn** | s'exécute à la création du graphique. | Type: valeur de callback. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule de callback. | 
| **Data** | stocke la matrice numérique tracée en lignes parallèles. | Type: matrice numérique. Valeurs prises en charge: matrice numérique non vide. | 
| **DataLabel** | définit le texte du libellé des données. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **DataNormalization** | choisit la mise à l'échelle des coordonnées numériques. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'range', 'none'. | 
| **DeleteFcn** | s'exécute à la suppression du graphique. | Type: valeur de callback. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule de callback. | 
| **DisplayName** | définit le libellé utilisé par les outils de légende. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **FontName** | définit la famille de police du texte du graphique. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de polices installées ou ''. | 
| **FontSize** | définit la taille du texte du graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs scalaires positives finies. | 
| **GroupData** | stocke les données de groupe utilisées pour colorer les lignes. | Type: vecteur. Valeurs prises en charge: [] ou une valeur par ligne de données. | 
| **GroupVariable** | stocke la variable de table utilisée pour le regroupement. | Type: texte, numérique ou sélecteur de table. Valeurs prises en charge: [] ou sélecteur d'une variable de la table source. | 
| **HandleVisibility** | contrôle la découverte du handle par les recherches graphiques. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | contrôle la réaction aux clics souris. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **InnerPosition** | stocke le rectangle intérieur du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **Interruptible** | contrôle l'interruption des callbacks en cours. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Jitter** | définit la gigue horizontale appliquée aux coordonnées. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs finies supérieures ou égales à 0. | 
| **Layout** | stocke les informations de placement en disposition tuilée. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle d'options de disposition. | 
| **LegendTitle** | définit le titre de la légende de groupe. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **LegendVisible** | contrôle l'affichage de la légende de groupe. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LineAlpha** | définit la transparence des lignes. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs de 0 a 1. | 
| **LineStyle** | définit le style des lignes tracées. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **LineWidth** | définit l'épaisseur des lignes tracées. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs scalaires positives finies. | 
| **MarkerSize** | définit la taille des marqueurs. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs scalaires positives finies. | 
| **MarkerStyle** | définit le style des marqueurs. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'o', '+', '\*', '.', 'x' et autres symboles de marqueur. | 
| **OuterPosition** | stocke le rectangle extérieur du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **Parent** | stocke le parent graphique. | Type: handle graphique scalaire. Valeurs prises en charge: handle parent graphique valide. | 
| **PickableParts** | contrôle les parties visibles selectionnables. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Position** | stocke le rectangle de position du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **PositionConstraint** | choisit le rectangle préserve pendant la disposition. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'outerposition', 'innerposition'. | 
| **Selected** | contrôle l'état de sélection. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | contrôle l'affichage de la sélection. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SourceTable** | stocke la table utilisée pour créer le graphique. | Type: table ou valeur vide. Valeurs prises en charge: [] ou table fournie à parallelplot. | 
| **Tag** | stocke un texte utilisateur. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **Title** | définit le titre du graphique. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: tout vecteur ligne de caractères ou chaîne scalaire. | 
| **Type** | identifie le type d'objet graphique. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'parallelplot'. | 
| **Units** | définit les unités des propriétés de position. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normalized', 'pixels', 'inches', 'centimeters', 'points', 'characters'. | 
| **UserData** | stocke les données utilisateur associées au graphique. | Type: toute valeur Nelson. Valeurs prises en charge: toute valeur. | 
| **Visible** | contrôle la visibilité du graphique. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 



## 💡 Exemple

Inspecter les propriétés de parallelplot.

```matlab
h = parallelplot([1 10 100; 2 20 50; 3 30 0]);
properties(h)
```


## 🔗 Voir aussi

[parallelplot](../../../graphics/1_plots/4_data_distribution_plots/parallelplot.md).