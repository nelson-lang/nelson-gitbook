# uicontrol properties

Propriétés de l'objet graphique uicontrol.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>uicontrol</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **BackgroundColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **BeingDeleted** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **CData** | remplace les données et recalcule les limites automatiques qui en dépendent. | Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: [] ou données de dimensions compatibles avec l'objet rendu. | 
| **Callback** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Children** | les opérations de parentage mettent le vecteur à jour. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **ContextMenu** | attache le menu utilisé par les actions de clic contextuel. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute lors de la création de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DeleteFcn** | s'exécute lors de la suppression de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Enable** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **Extent** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **FontAngle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'italic'. | 
| **FontName** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de police système ou 'FixedWidth'. | 
| **FontSize** | recalcule la géométrie, les limites ou la disposition. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. | 
| **FontUnits** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **FontWeight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'bold'. | 
| **ForegroundColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HorizontalAlignment** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **InnerPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **KeyPressFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **KeyReleaseFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **ListboxTop** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **Max** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **Min** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **OuterPosition** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Parent** | change le parent et met à jour Children sur les anciens et nouveaux parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet. | 
| **Position** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **SliderStep** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **String** | met à jour le contenu texte affiché. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire, tableau de chaînes ou tableau de cellules de vecteurs ligne de caractères. | 
| **Style** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne. | 
| **Tag** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet. | 
| **Tooltip** | met à jour le texte d'aide affiché par les éléments d'interface interactifs. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire, tableau de chaînes, tableau de cellules de vecteurs ligne de caractères ou texte vide. | 
| **Type** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'. | 
| **Units** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **UserData** | met à jour l'état stocké de l'objet. | Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: [], tableaux numériques, texte, cellules, structures ou handles. | 
| **Value** | met à jour l'état stocké de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **Visible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 



## 💡 Exemple

Créer l'objet graphique et lister ses propriétés.

```matlab
f = figure('Visible', 'off');
h = uicontrol('Parent', f, 'Style', 'pushbutton', 'String', 'OK');
names = properties(h);
close(f)
```


## 🔗 Voir aussi

[uicontrol](../../../graphics/2_graphics_objects/3_ui_controls/uicontrol.md), [properties](../../../handle/properties.md), [get](../../../handle/get.md), [set](../../../handle/set.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| --   | Page de propriétés ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
