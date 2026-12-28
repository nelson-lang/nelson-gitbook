# donutchart properties

Propriétés de l'objet graphique donutchart.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>donutchart</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **CategoryCounts** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **CenterLabel** | met à jour le libellé dessine au centre du donutchart. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **CenterLabelFontSize** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **CenterLabelFontSizeMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ColorOrder** | modifie les couleurs sélectionnées automatiquement pour les séries suivantes. | Type: matrice numérique finie. Valeurs prises en charge: matrice RGB m-par-3 avec valeurs dans [0,1]. | 
| **Data** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **DataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **DataVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **Direction** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'reverse'. | 
| **DisplayOrder** | change l'ordre affiche des groupes ou variables du graphique. | Type: mot-clé texte ou vecteur d'ordre. Valeurs prises en charge: 'ascend', 'descend' ou vecteur d'indices d'affichage pris en charge par le graphique. | 
| **EdgeColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value or color mode keyword. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB', 'none', 'flat', 'interp'. | 
| **ExplodedWedges** | change les secteurs de piechart ou donutchart dessinés séparés du centre. | Type: vecteur numérique ou logique. Valeurs prises en charge: valeur vide ou vecteur avec un élément par secteur; les entrées non nulles décalent le secteur correspondant. | 
| **FaceAlpha** | met à jour le rendu au prochain rafraîchissement graphique. | Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans [0,1]; les tableaux doivent correspondre aux données rendues associées. | 
| **FaceColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value or color mode keyword. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB', 'none', 'flat', 'interp'. | 
| **FontColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **FontName** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de police système ou 'FixedWidth'. | 
| **FontSize** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **FontSizeMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **InnerPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **InnerRadius** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **Interpreter** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'tex', 'none'. | 
| **LabelStyle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne. | 
| **LabelStyleMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Labels** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **LabelsMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Layout** | met à jour le placement demande au gestionnaire de layout parent. | Type: objet d'options de layout ou valeur vide. Valeurs prises en charge: informations de layout stockées par les gestionnaires parents, y compris le placement en tuile quand l'objet le prend en charge. | 
| **LegendTitle** | met à jour le titre affiche au-dessus des entrées de légende. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **LegendVisible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **LineWidth** | met à jour le rendu au prochain rafraîchissement graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **Names** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **NamesMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **NamesVariable** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **NumDisplayWedges** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **OuterPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Parent** | change le parent et met à jour Children sur les anciens et nouveaux parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet. | 
| **Position** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **PositionConstraint** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Proportions** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **ShowOthers** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **SourceTable** | met à jour l'état stocké de l'objet. | Type: table or empty array. Valeurs prises en charge: [] ou table utilisée par les propriétés de nom de variable. | 
| **StartAngle** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **Title** | met à jour le titre affiche ou l'objet titre associé à l'objet graphique. | Type: objet texte graphique ou valeur texte, selon la classe d'objet. Valeurs prises en charge: objet texte de titre, vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **Type** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'. | 
| **Units** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **Visible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **WedgeDisplayData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **WedgeDisplayNames** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 



## 💡 Exemple

Créer l'objet graphique et lister ses propriétés.

```matlab
f = figure('Visible', 'off');
h = donutchart(f, [1 2 3]);
names = properties(h);
close(f)
```


## 🔗 Voir aussi

[donutchart](../../../graphics/1_plots/6_discrete_data_plots/donutchart.md), [properties](../../../handle/properties.md), [get](../../../handle/get.md), [set](../../../handle/set.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| --   | Page de propriétés ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
