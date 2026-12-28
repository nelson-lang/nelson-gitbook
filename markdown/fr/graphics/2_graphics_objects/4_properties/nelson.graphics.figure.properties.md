# figure properties

Propriétés de l'objet graphique figure.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>figure</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Alphamap** | met à jour le rendu au prochain rafraîchissement graphique. | Type: vecteur numérique fini. Valeurs prises en charge: valeurs alpha numériques dans [0,1]. | 
| **AutoResizeChildren** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **BeingDeleted** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Children** | les opérations de parentage mettent le vecteur à jour. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Clipping** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **CloseRequestFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Color** | couleur de fond de la figure. Par défaut : gris clair [0.94 0.94 0.94] (thème clair). Les exports (saveas) utilisent un fond blanc tant que InvertHardcopy vaut 'on'. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **Colormap** | met à jour le rendu au prochain rafraîchissement graphique. | Type: matrice numérique finie. Valeurs prises en charge: matrice RGB m-par-3 avec valeurs dans [0,1]. | 
| **ContextMenu** | attache le menu utilisé par les actions de clic contextuel. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute lors de la création de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **CurrentAxes** | change la cible de figure utilisée par les commandes de trace qui opèrent sur les axes courants. | Type: handle graphique d'axes. Valeurs prises en charge: axes ou axes polaires enfant de la figure, ou handle graphique vide. | 
| **CurrentCharacter** | rapporte l'état d'entrée clavier pour la figure courante. | Type: valeur texte d'un caractère. Valeurs prises en charge: vecteur ligne de caractères ou chaîne scalaire contenant le dernier caractère, ou texte vide. | 
| **CurrentObject** | rapporte l'objet actuellement cible par l'interaction de figure. | Type: handle graphique. Valeurs prises en charge: handle de l'objet enfant sous le pointeur ou cible d'interaction courante, ou handle graphique vide. | 
| **CurrentPoint** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **DeleteFcn** | s'exécute lors de la suppression de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DevicePixelRatio** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **DockControls** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **DrawLater** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **FileName** | stocke le chemin de fichier associé à une figure persistée ou chargée. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **GraphicsSmoothing** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **Icon** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, image array, or empty array. Valeurs prises en charge: [], chemin d'image ou données image. | 
| **InnerPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **IntegerHandle** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **InvertHardcopy** | 'on' (par défaut) : saveas exporte la figure avec un fond blanc quelle que soit sa couleur. 'off' : l'export conserve la couleur de fond affichée. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **KeyPressFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **KeyReleaseFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **MenuBar** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'figure', 'auto'. | 
| **Name** | met à jour le nom de l'objet affiché par les fenêtres, gestionnaires ou l'inspection d'objet. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **NextPlot** | choisit comment la prochaine commande graphique réutilise ou réinitialise les enfants. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'add', 'replace', 'replacechildren', 'replaceall', 'new'. | 
| **Number** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **NumberTitle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **OuterPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **PaperOrientation** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'vertical', 'horizontal'. | 
| **PaperPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **PaperPositionMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **PaperSize** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **PaperType** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'usletter', 'a4', 'a3', 'a5', 'b4', 'b5', 'tabloid' ou 'legal'. | 
| **PaperUnits** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **Parent** | change le parent et met à jour Children sur les anciens et nouveaux parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet. | 
| **Pointer** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'arrow', 'crosshair', 'ibeam', 'watch', 'topl', 'topr', 'botl', 'botr', 'circle', 'cross', 'fleur', 'left', 'right', 'top', 'bottom', 'custom'. | 
| **PointerShapeCData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **PointerShapeHotSpot** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Position** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Renderer** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'opengl', 'painters'. | 
| **RendererMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Resize** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **SelectionHighlight** | 'off' masque le cadre dessine autour de l'axes sous le pointeur pour tous les axes de la figure ; les gestes de navigation restent disponibles. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **Scrollable** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **SelectionType** | dernier appui de bouton souris, défini avant l'exécution de WindowButtonDownFcn: 'normal' pour un clic gauche, 'extend' pour maj-gauche ou le bouton du milieu, 'alt' pour ctrl-gauche ou le bouton droit, 'open' pour un double clic. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'extend', 'alt', 'open'. | 
| **SizeChangedFcn** | s'exécute quand la taille de la zone de dessin change, avant le retour de l'instruction qui a redimensionné la figure ; une fois à la création s'il est passé au constructeur, une fois quand une figure invisible est affichée, jamais tant que AutoResizeChildren vaut 'on'. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Tag** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet. | 
| **Theme** | renvoie l'objet de thème graphique actif; l'affectation de 'light' ou 'dark' met à jour le rendu au prochain rafraîchissement graphique. | Type: objet de thème graphique en lecture, chaîne scalaire ou vecteur ligne de caractères en écriture. Valeurs prises en charge en affectation: 'light', 'dark'. | 
| **ThemeChangedFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **ThemeMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **ToolBar** | 'none' masque les outils de navigation et la barre de détails du trace, dans la fenêtre native et dans le panneau figure web ; les gestes souris et les raccourcis clavier restent disponibles. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'none', 'figure', 'auto'. | 
| **Type** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'. | 
| **Units** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **UserData** | met à jour l'état stocké de l'objet. | Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: [], tableaux numériques, texte, cellules, structures ou handles. | 
| **Visible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **WindowButtonDownFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **WindowButtonMotionFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **WindowButtonUpFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **WindowKeyPressFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **WindowKeyReleaseFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **WindowScrollWheelFcn** | le système d'événements graphiques l'invoque pour l'événement associé ; une fois défini, il remplace le zoom intègre des axes a la molette. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **WindowState** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'minimized', 'maximized', 'fullscreen'. | 
| **WindowStyle** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'modal', 'docked'. | 



## 💡 Exemple

Créer l'objet graphique et lister ses propriétés.

```matlab
h = figure('Visible', 'off');
names = properties(h);
close(h)
```


## 🔗 Voir aussi

[figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [properties](../../../handle/properties.md), [get](../../../handle/get.md), [set](../../../handle/set.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | Page de propriétés ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
