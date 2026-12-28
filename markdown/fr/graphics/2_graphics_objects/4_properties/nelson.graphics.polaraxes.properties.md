# polaraxes properties

Propriétés de l'objet graphique polaraxes.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>polaraxes</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **ALim** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: deux valeurs finies croissantes [min max]. | 
| **ALimMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **AlphaScale** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'linear', 'log'. | 
| **Alphamap** | met à jour le rendu au prochain rafraîchissement graphique. | Type: vecteur numérique fini. Valeurs prises en charge: valeurs alpha numériques dans [0,1]. | 
| **AmbientLightColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **BeingDeleted** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Box** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **BoxStyle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **CLim** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: deux valeurs finies croissantes [min max]. | 
| **CLimMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **CameraPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **CameraPositionMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **CameraTarget** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **CameraTargetMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **CameraUpVector** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **CameraUpVectorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **CameraViewAngle** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **CameraViewAngleMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Children** | les opérations de parentage mettent le vecteur à jour. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Clipping** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **ClippingStyle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne. | 
| **Color** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **ColorOrder** | modifie les couleurs sélectionnées automatiquement pour les séries suivantes. | Type: matrice numérique finie. Valeurs prises en charge: matrice RGB m-par-3 avec valeurs dans [0,1]. | 
| **ColorOrderIndex** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **ColorScale** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **Colormap** | met à jour le rendu au prochain rafraîchissement graphique. | Type: matrice numérique finie. Valeurs prises en charge: matrice RGB m-par-3 avec valeurs dans [0,1]. | 
| **ContextMenu** | attache le menu utilisé par les actions de clic contextuel. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute lors de la création de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **CurrentPoint** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **DataAspectRatio** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **DataAspectRatioMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **DataLimits** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: deux valeurs finies croissantes [min max]. | 
| **DeleteFcn** | s'exécute lors de la suppression de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **FontAngle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'italic'. | 
| **FontName** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de police système ou 'FixedWidth'. | 
| **FontSize** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **FontSizeMode** | 'auto' (défaut): FontSize vaut la taille par défaut, réduite pour une petite zone de trace (jusqu'a 80%, par demi-points, si la largeur est sous 300 pixels ou la hauteur sous 240 pixels); le titre et les libellés suivent. 'manual' (fixe en affectant FontSize) conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **FontSmoothing** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **FontUnits** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **FontWeight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'bold'. | 
| **GridAlpha** | met à jour le rendu au prochain rafraîchissement graphique. | Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans [0,1]; les tableaux doivent correspondre aux données rendues associées. | 
| **GridAlphaMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **GridColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **GridColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **GridLineStyle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **GridLineWidth** | met à jour le rendu au prochain rafraîchissement graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **GridLineWidthMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | inclut ou exclut l'objet des tests de sélection souris. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **InnerPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **InteractionOptions** | met à jour l'état stocké de l'objet. | Type: interaction object, structure, cell array, or empty array. Valeurs prises en charge: [] ou définitions d'interaction pour axes et graphiques. | 
| **Interactions** | met à jour l'état stocké de l'objet. | Type: interaction object, structure, cell array, or empty array. Valeurs prises en charge: [] ou définitions d'interaction pour axes et graphiques. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LabelFontSizeMultiplier** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **Layer** | contrôle si les grilles et graduations d'axes sont dessinées derrière ou devant les enfants traces. | Type: mot-clé texte. Valeurs prises en charge: 'bottom' ou 'top'. | 
| **Layout** | met à jour le placement demande au gestionnaire de layout parent. | Type: objet d'options de layout ou valeur vide. Valeurs prises en charge: informations de layout stockées par les gestionnaires parents, y compris le placement en tuile quand l'objet le prend en charge. | 
| **Legend** | lie le graphique a la légende qui le représente. | Type: objet légende graphique ou handle vide. Valeurs prises en charge: objet légende associé au graphique, ou handle graphique vide si aucune légende n'est attachée. | 
| **LineStyleCyclingMethod** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **LineStyleOrder** | modifie les styles de ligne sélectionnés automatiquement pour les séries suivantes. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **LineStyleOrderIndex** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **LineWidth** | met à jour le rendu au prochain rafraîchissement graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **MinorGridAlpha** | met à jour le rendu au prochain rafraîchissement graphique. | Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans [0,1]; les tableaux doivent correspondre aux données rendues associées. | 
| **MinorGridAlphaMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **MinorGridColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **MinorGridColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **MinorGridLineStyle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.', 'none'. | 
| **MinorGridLineWidth** | met à jour le rendu au prochain rafraîchissement graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **MinorGridLineWidthMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **NextPlot** | choisit comment la prochaine commande graphique réutilise ou réinitialise les enfants. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'add', 'replace', 'replacechildren', 'replaceall', 'new'. | 
| **NextSeriesIndex** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **OuterPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Parent** | change le parent et met à jour Children sur les anciens et nouveaux parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet. | 
| **PickableParts** | choisit quelles parties visibles ou invisibles peuvent recevoir les clics. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **PlotBoxAspectRatio** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **PlotBoxAspectRatioMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Position** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **PositionConstraint** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **PositionMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Projection** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'orthographic', 'perspective'. | 
| **RLim** | met à jour les limites radiales et bascule le mode des limites radiales en manuel si applicable. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: vecteur fini croissant [rmin rmax]. | 
| **RLimMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **RTick** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: [] ou vecteur numérique fini, normalement croissant. | 
| **RTickLabel** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **RTickLabelMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **RTickMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Selected** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SortMethod** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'childorder', 'depth'. | 
| **Subtitle** | met à jour le sous-titre affiche ou l'objet sous-titre. | Type: objet texte graphique ou valeur texte, selon la classe d'objet. Valeurs prises en charge: objet texte de sous-titre, vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **SubtitleFontWeight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'bold'. | 
| **Tag** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet. | 
| **TextHeight** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **ThetaAxis** | expose la règle numérique qui rend l'axe theta. | Type: objet NumericRuler. Valeurs prises en charge: un handle NumericRuler scalaire. | 
| **ThetaAxisUnits** | définit les unités d'angle pour les limites theta, les graduations theta et leurs étiquettes. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'degrees', 'radians'. | 
| **ThetaLim** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: deux valeurs finies croissantes [min max]. | 
| **ThetaLimMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ThetaTick** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: [] ou vecteur numérique fini, normalement croissant. | 
| **ThetaTickLabel** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **ThetaTickLabelMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ThetaTickMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **TickDir** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'in', 'out', 'both', 'none'. | 
| **TickDirMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **TickLabelInterpreter** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **TickLength** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **TightInset** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Title** | met à jour le titre affiche ou l'objet titre associé à l'objet graphique. | Type: objet texte graphique ou valeur texte, selon la classe d'objet. Valeurs prises en charge: objet texte de titre, vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **TitleFontSizeMultiplier** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **TitleFontWeight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'bold'. | 
| **TitleHorizontalAlignment** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **Toolbar** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'figure', 'auto'. | 
| **Type** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'. | 
| **Units** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **UserData** | met à jour l'état stocké de l'objet. | Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: [], tableaux numériques, texte, cellules, structures ou handles. | 
| **View** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Visible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **XAxis** | expose l'état de règle utilisé pour graduations, limites, échelle et libellés. | Type: objet règle d'axe. Valeurs prises en charge: objet règle d'axe associé à la direction x. | 
| **XColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **XLimitMethod** | sélectionne le calcul automatique des limites de l'axe x. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'tickaligned', 'tight', 'padded'. | 
| **XMinorTick** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: [] ou vecteur numérique fini, normalement croissant. | 
| **XTickLabelRotation** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **XTickLabelRotationMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YAxis** | expose l'état de règle utilisé pour graduations, limites, échelle et libellés. | Type: objet règle d'axe. Valeurs prises en charge: objet règle d'axe associé à la direction y. | 
| **YColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YLimitMethod** | sélectionne le calcul automatique des limites de l'axe y. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'tickaligned', 'tight', 'padded'. | 
| **YMinorTick** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: [] ou vecteur numérique fini, normalement croissant. | 
| **YTickLabelRotation** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **YTickLabelRotationMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ZAxis** | expose l'état de règle utilisé pour graduations, limites, échelle et libellés. | Type: objet règle d'axe. Valeurs prises en charge: objet règle d'axe associé à la direction z. | 
| **ZColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ZLimitMethod** | sélectionne le calcul automatique des limites de l'axe z. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'tickaligned', 'tight', 'padded'. | 
| **ZMinorTick** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: [] ou vecteur numérique fini, normalement croissant. | 
| **ZTickLabelRotation** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées. | 
| **ZTickLabelRotationMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **RAxis** | expose la règle numérique qui rend l'axe radial. | Type: objet NumericRuler. Valeurs prises en charge: un handle NumericRuler scalaire. | 
| **RAxisLocation** | positionne les étiquettes de graduation de l'axe radial a l'angle donné. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **RAxisLocationMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **RColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **RColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **RDir** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'reverse'. | 
| **RGrid** | affiche ou masque les lignes de grille radiales. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **RMinorGrid** | affiche ou masque les lignes de grille radiales secondaires. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **RMinorTick** | affiche ou masque les graduations radiales secondaires. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **RTickLabelRotation** | met à jour le rendu au prochain rafraîchissement graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **RTickLabelRotationMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ThetaColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **ThetaColorMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ThetaDir** | définit le sens de rotation des angles theta croissants. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'counterclockwise', 'clockwise'. | 
| **ThetaGrid** | affiche ou masque les lignes de grille angulaires. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **ThetaMinorGrid** | affiche ou masque les lignes de grille angulaires secondaires. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **ThetaMinorTick** | affiche ou masque les graduations angulaires secondaires. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **ThetaZeroLocation** | définit la direction de référence zéro degré. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'right', 'top', 'left', 'bottom'. | 



## 💡 Exemple

Créer l'objet graphique et lister ses propriétés.

```matlab
f = figure('Visible', 'off');
h = polaraxes('Parent', f);
names = properties(h);
close(f)
```


## 🔗 Voir aussi

[polaraxes](../../../graphics/1_plots/2_polar_plots/polaraxes.md), [properties](../../../handle/properties.md), [get](../../../handle/get.md), [set](../../../handle/set.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| --   | Page de propriétés ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
