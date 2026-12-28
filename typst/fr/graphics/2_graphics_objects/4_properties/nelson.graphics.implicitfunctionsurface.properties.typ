#import "../../nelson_help.typ": *

= implicitfunctionsurface properties <graphics:2_graphics_objects.4_properties.nelson.graphics.implicitfunctionsurface.properties>

Propriétés de l'objet graphique implicitfunctionsurface.

== Description

Cette page documente les propriétés visibles retournées par properties pour un objet graphique implicitfunctionsurface.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[AlignVertexCenters];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[AlphaData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[AlphaDataMapping];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[AmbientStrength];], [change la contribution de lumière ambiante utilisée pour les faces rendues.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1.], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation utilisées par les outils interactifs et l'inspection d'objet.], [Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation associée à l'objet graphique, ou handle graphique vide si aucune annotation n'est attachée.], 
  [#strong[BackFaceLighting];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'flat', 'gouraud'.], 
  [#strong[BeingDeleted];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'.], 
  [#strong[BusyAction];], [contrôle si un callback interrompant est mis en file ou annule.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute quand l'objet reçoit un événement bouton souris.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[CData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[CDataMapping];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[CDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[CDataSource];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[Children];], [les opérations de parentage mettent le vecteur à jour.], [Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[Clipping];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[ContextMenu];], [attache le menu utilisé par les actions de clic contextuel.], [Type: graphics object handle scalar. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[CreateFcn];], [s'exécute lors de la création de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[DataTipTemplate];], [met à jour le contenu utilisé par les bulles de données interactives.], [Type: objet modèle de bulle de données ou handle vide. Valeurs prises en charge: objet modèle de bulle de données possédé par l'objet graphique, ou handle graphique vide si les bulles ne sont pas configurées.], 
  [#strong[DeleteFcn];], [s'exécute lors de la suppression de l'objet.], [Type: callback value. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback.], 
  [#strong[DiffuseStrength];], [change la contribution de lumière diffuse utilisée pour les faces rendues.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1.], 
  [#strong[DisplayName];], [met à jour le libellé utilisé par les entrées de légende et l'identification de l'objet.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire.], 
  [#strong[EdgeAlpha];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans \[0,1\]; les tableaux doivent correspondre aux données rendues associées.], 
  [#strong[EdgeColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value or color mode keyword. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'none', 'flat', 'interp'.], 
  [#strong[EdgeLighting];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'flat', 'gouraud'.], 
  [#strong[FaceAlpha];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans \[0,1\]; les tableaux doivent correspondre aux données rendues associées.], 
  [#strong[FaceColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value or color mode keyword. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'none', 'flat', 'interp'.], 
  [#strong[FaceLighting];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'flat', 'gouraud'.], 
  [#strong[FaceNormals];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: matrice numérique finie. Valeurs prises en charge: \[\] ou matrice avec une ligne par sommet, normale, point ou segment de contour.], 
  [#strong[FaceNormalsMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[FaceVertexAlphaData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[FaceVertexCData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[FaceVertexCDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[Faces];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: integer matrix. Valeurs prises en charge: indices referencant les lignes de Vertices.], 
  [#strong[Function];], [rééchantillonne la surface implicite et rafraîchit Faces et Vertices.], [Type: handle de fonction. Valeurs prises en charge: handle de fonction scalaire évalue sur la grille d'échantillonnage de la surface implicite.], 
  [#strong[HandleVisibility];], [contrôle si les fonctions de recherche de handles peuvent trouver l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[HitTest];], [inclut ou exclut l'objet des tests de sélection souris.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[Interpolation];], [change l'interpolation des couleurs ou échantillons entre les valeurs de données stockées.], [Type: mot-clé texte. Valeurs prises en charge: 'nearest', 'linear' ou 'none'.], 
  [#strong[Interruptible];], [contrôle si un callback en cours peut être interrompu.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[LineJoin];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'miter', 'round', 'chamfer'.], 
  [#strong[LineStyle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'.], 
  [#strong[LineWidth];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0.], 
  [#strong[Marker];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'o', '+', '\*', '.', 'x', '\_', '|', 'square', 'diamond', '^', 'v', '\>', '\<', 'pentagram', 'hexagram', 'none'.], 
  [#strong[MarkerEdgeColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: valeur de couleur ou mot-clé de couleur de marqueur. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'auto', 'none', 'flat'.], 
  [#strong[MarkerFaceColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: valeur de couleur ou mot-clé de couleur de marqueur. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'auto', 'none', 'flat'.], 
  [#strong[MarkerSize];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[MaxRenderedResolution];], [met à jour l'état stocké de l'objet.], [Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété.], 
  [#strong[MeshDensity];], [change la densité de la grille d'échantillonnage et rééchantillonne la surface implicite.], [Type: scalaire entier positif. Valeurs prises en charge: entier fini supérieur ou égal à 2.], 
  [#strong[MeshStyle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne.], 
  [#strong[Parent];], [change le parent et met à jour Children sur les anciens et nouveaux parents.], [Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet.], 
  [#strong[PickableParts];], [choisit quelles parties visibles ou invisibles peuvent recevoir les clics.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'.], 
  [#strong[Selected];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SelectionHighlight];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[SeriesIndex];], [met à jour l'état stocké de l'objet.], [Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété.], 
  [#strong[SpecularColorReflectance];], [change la contribution de la couleur de l'objet aux reflets spéculaires.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1.], 
  [#strong[SpecularExponent];], [change la netteté des reflets spéculaires dans les calculs d'éclairage.], [Type: scalaire numérique. Valeurs prises en charge: scalaire positif fini contrôlant la taille des reflets.], 
  [#strong[SpecularStrength];], [change l'intensité des reflets spéculaires dans les calculs d'éclairage.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini de 0 a 1.], 
  [#strong[Tag];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet.], 
  [#strong[Type];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'.], 
  [#strong[UserData];], [met à jour l'état stocké de l'objet.], [Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: \[\], tableaux numériques, texte, cellules, structures ou handles.], 
  [#strong[VertexNormals];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: matrice numérique finie. Valeurs prises en charge: \[\] ou matrice avec une ligne par sommet, normale, point ou segment de contour.], 
  [#strong[VertexNormalsMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[Vertices];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: matrice numérique finie. Valeurs prises en charge: \[\] ou matrice avec une ligne par sommet, normale, point ou segment de contour.], 
  [#strong[Visible];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[XData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[XDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[XDataSource];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[XRange];], [change la plage d'échantillonnage et rééchantillonne la surface implicite.], [Type: vecteur numérique à deux éléments. Valeurs prises en charge: vecteur fini croissant \[min max\].], 
  [#strong[XRangeMode];], ['auto' utilise la plage d'échantillonnage par défaut; 'manual' conserve la plage affectée.], [Type: mot-clé texte. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[YData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[YDataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[YDataSource];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[YRange];], [change la plage d'échantillonnage et rééchantillonne la surface implicite.], [Type: vecteur numérique à deux éléments. Valeurs prises en charge: vecteur fini croissant \[min max\].], 
  [#strong[YRangeMode];], ['auto' utilise la plage d'échantillonnage par défaut; 'manual' conserve la plage affectée.], [Type: mot-clé texte. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[ZData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[ZDataSource];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[ZRange];], [change la plage z d'échantillonnage et rééchantillonne la surface implicite.], [Type: vecteur numérique à deux éléments. Valeurs prises en charge: vecteur fini croissant \[min max\].], 
  [#strong[ZRangeMode];], ['auto' utilise la plage z d'échantillonnage par défaut; 'manual' conserve la plage affectée.], [Type: mot-clé texte. Valeurs prises en charge: 'auto' ou 'manual'.], 
)

== Exemple

Créer l'objet graphique et lister ses propriétés.

``````matlab
f = figure('Visible', 'off');
ax = axes('Parent', f);
h = fimplicit3(ax, @(x, y, z) x.^2 + y.^2 + z.^2 - 1);
names = properties(h);
close(f)
``````


== Voir aussi

#nlink(<graphics:1_plots.7_surfaces_volumes_polygons.fimplicit3>)[fimplicit3];, #nlink(<graphics:1_plots.7_surfaces_volumes_polygons.fimplicit3>)[fimplicit3];, #nlink(<graphics:1_plots.7_surfaces_volumes_polygons.fimplicit>)[fimplicit];, #nlink(<graphics:1_plots.7_surfaces_volumes_polygons.fimplicit>)[fimplicit];, #nlink(<graphics:1_plots.7_surfaces_volumes_polygons.fimplicit3>)[fimplicit3];, #nlink(<handle:properties>)[properties];, #nlink(<handle:get>)[get];, #nlink(<handle:set>)[set];.
