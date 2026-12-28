# implicitfunctionsurface properties

Propriétés de l'objet graphique implicitfunctionsurface.

## 📄 Description


Cette page documente les propriétés visibles retournées par properties pour un objet graphique implicitfunctionsurface. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **AlignVertexCenters** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **AlphaData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **AlphaDataMapping** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **AmbientStrength** | change la contribution de lumière ambiante utilisée pour les faces rendues. | Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1. | 
| **Annotation** | met à jour les métadonnées d'annotation utilisées par les outils interactifs et l'inspection d'objet. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation associée à l'objet graphique, ou handle graphique vide si aucune annotation n'est attachée. | 
| **BackFaceLighting** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'flat', 'gouraud'. | 
| **BeingDeleted** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **CData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **CDataMapping** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **CDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **CDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **Children** | les opérations de parentage mettent le vecteur à jour. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Clipping** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **ContextMenu** | attache le menu utilisé par les actions de clic contextuel. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute lors de la création de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DataTipTemplate** | met à jour le contenu utilisé par les bulles de données interactives. | Type: objet modèle de bulle de données ou handle vide. Valeurs prises en charge: objet modèle de bulle de données possédé par l'objet graphique, ou handle graphique vide si les bulles ne sont pas configurées. | 
| **DeleteFcn** | s'exécute lors de la suppression de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DiffuseStrength** | change la contribution de lumière diffuse utilisée pour les faces rendues. | Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1. | 
| **DisplayName** | met à jour le libellé utilisé par les entrées de légende et l'identification de l'objet. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire. | 
| **EdgeAlpha** | met à jour le rendu au prochain rafraîchissement graphique. | Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans [0,1]; les tableaux doivent correspondre aux données rendues associées. | 
| **EdgeColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value or color mode keyword. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB', 'none', 'flat', 'interp'. | 
| **EdgeLighting** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'flat', 'gouraud'. | 
| **FaceAlpha** | met à jour le rendu au prochain rafraîchissement graphique. | Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans [0,1]; les tableaux doivent correspondre aux données rendues associées. | 
| **FaceColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value or color mode keyword. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB', 'none', 'flat', 'interp'. | 
| **FaceLighting** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'flat', 'gouraud'. | 
| **FaceNormals** | met à jour le rendu au prochain rafraîchissement graphique. | Type: matrice numérique finie. Valeurs prises en charge: [] ou matrice avec une ligne par sommet, normale, point ou segment de contour. | 
| **FaceNormalsMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **FaceVertexAlphaData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **FaceVertexCData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **FaceVertexCDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Faces** | met à jour le rendu au prochain rafraîchissement graphique. | Type: integer matrix. Valeurs prises en charge: indices referencant les lignes de Vertices. | 
| **Function** | rééchantillonne la surface implicite et rafraîchit Faces et Vertices. | Type: handle de fonction. Valeurs prises en charge: handle de fonction scalaire évalue sur la grille d'échantillonnage de la surface implicite. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | inclut ou exclut l'objet des tests de sélection souris. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Interpolation** | change l'interpolation des couleurs ou échantillons entre les valeurs de données stockées. | Type: mot-clé texte. Valeurs prises en charge: 'nearest', 'linear' ou 'none'. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LineJoin** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'miter', 'round', 'chamfer'. | 
| **LineStyle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **LineWidth** | met à jour le rendu au prochain rafraîchissement graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **Marker** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'o', '+', '\*', '.', 'x', '\_', '\|', 'square', 'diamond', '^', 'v', '>', '<', 'pentagram', 'hexagram', 'none'. | 
| **MarkerEdgeColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: valeur de couleur ou mot-clé de couleur de marqueur. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB', 'auto', 'none', 'flat'. | 
| **MarkerFaceColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: valeur de couleur ou mot-clé de couleur de marqueur. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB', 'auto', 'none', 'flat'. | 
| **MarkerSize** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **MaxRenderedResolution** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **MeshDensity** | change la densité de la grille d'échantillonnage et rééchantillonne la surface implicite. | Type: scalaire entier positif. Valeurs prises en charge: entier fini supérieur ou égal à 2. | 
| **MeshStyle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne. | 
| **Parent** | change le parent et met à jour Children sur les anciens et nouveaux parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet. | 
| **PickableParts** | choisit quelles parties visibles ou invisibles peuvent recevoir les clics. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Selected** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SeriesIndex** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **SpecularColorReflectance** | change la contribution de la couleur de l'objet aux reflets spéculaires. | Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1. | 
| **SpecularExponent** | change la netteté des reflets spéculaires dans les calculs d'éclairage. | Type: scalaire numérique. Valeurs prises en charge: scalaire positif fini contrôlant la taille des reflets. | 
| **SpecularStrength** | change l'intensité des reflets spéculaires dans les calculs d'éclairage. | Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1. | 
| **Tag** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet. | 
| **Type** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'. | 
| **UserData** | met à jour l'état stocké de l'objet. | Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: [], tableaux numériques, texte, cellules, structures ou handles. | 
| **VertexNormals** | met à jour le rendu au prochain rafraîchissement graphique. | Type: matrice numérique finie. Valeurs prises en charge: [] ou matrice avec une ligne par sommet, normale, point ou segment de contour. | 
| **VertexNormalsMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Vertices** | met à jour le rendu au prochain rafraîchissement graphique. | Type: matrice numérique finie. Valeurs prises en charge: [] ou matrice avec une ligne par sommet, normale, point ou segment de contour. | 
| **Visible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **XData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **XDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **XDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **XRange** | change la plage d'échantillonnage et rééchantillonne la surface implicite. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: vecteur fini croissant [min max]. | 
| **XRangeMode** | 'auto' utilise la plage d'échantillonnage par défaut; 'manual' conserve la plage affectée. | Type: mot-clé texte. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **YData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **YDataMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **YRange** | change la plage d'échantillonnage et rééchantillonne la surface implicite. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: vecteur fini croissant [min max]. | 
| **YRangeMode** | 'auto' utilise la plage d'échantillonnage par défaut; 'manual' conserve la plage affectée. | Type: mot-clé texte. Valeurs prises en charge: 'auto' ou 'manual'. | 
| **ZData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **ZDataSource** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail/table. | 
| **ZRange** | change la plage z d'échantillonnage et rééchantillonne la surface implicite. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: vecteur fini croissant [min max]. | 
| **ZRangeMode** | 'auto' utilise la plage z d'échantillonnage par défaut; 'manual' conserve la plage affectée. | Type: mot-clé texte. Valeurs prises en charge: 'auto' ou 'manual'. | 



## 💡 Exemple

Créer l'objet graphique et lister ses propriétés.

```matlab
f = figure('Visible', 'off');
ax = axes('Parent', f);
h = fimplicit3(ax, @(x, y, z) x.^2 + y.^2 + z.^2 - 1);
names = properties(h);
close(f)
```


## 🔗 Voir aussi

[fimplicit3](../../../graphics/1_plots/7_surfaces_volumes_polygons/fimplicit3.md), [fimplicit3](../../../graphics/1_plots/7_surfaces_volumes_polygons/fimplicit3.md), [fimplicit](../../../graphics/1_plots/7_surfaces_volumes_polygons/fimplicit.md), [fimplicit](../../../graphics/1_plots/7_surfaces_volumes_polygons/fimplicit.md), [fimplicit3](../../../graphics/1_plots/7_surfaces_volumes_polygons/fimplicit3.md), [properties](../../../handle/properties.md), [get](../../../handle/get.md), [set](../../../handle/set.md).