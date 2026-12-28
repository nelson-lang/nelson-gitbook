# legend properties

Propriétés de l'objet graphique legend.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>legend</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Title** | met à jour le titre affiche ou l'objet titre associe à l'objet graphique. | Type: objet texte graphique ou valeur texte, selon la classe d'objet. Valeurs prises en charge: objet texte de titre, vecteur ligne de caractères, chaîne scalaire ou texte vide. | 
| **AutoUpdate** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **Box** | met à jour le rendu au prochain rafraîchissement graphique. | Type: on/off value. Valeurs prises en charge: 'on', 'off', true ou false. | 
| **BackgroundAlpha** | met à jour le rendu au prochain rafraîchissement graphique. | Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans [0,1]; les tableaux doivent correspondre aux données rendues associées. | 
| **Color** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **EdgeColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value or color mode keyword. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB', 'none', 'flat', 'interp'. | 
| **FontName** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de police système ou 'FixedWidth'. | 
| **FontSize** | recalcule la géométrie, les limites ou la disposition. En mode FontSizeMode 'auto', vaut 0,9 fois la FontSize des axes associés et la suit. | Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie. La définir passe FontSizeMode à 'manual'. | 
| **FontSizeMode** | 'auto' recalcule FontSize à partir de la FontSize des axes associés. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto' (défaut), 'manual'. | 
| **FontUnits** | conservée pour compatibilité; ne convertit pas FontSize. | Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'points' (défaut), 'normalized', 'inches', 'centimeters', 'pixels'. | 
| **FontAngle** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'italic'. | 
| **FontWeight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'bold'. | 
| **Interpreter** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'tex', 'none'. | 
| **ItemHitFcn** | le système d'événements graphiques l'invoque pour l'événement associé. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **ItemTokenSize** | met à jour le rendu au prochain rafraîchissement graphique. | Type: vecteur numérique à deux éléments. Valeurs prises en charge: [largeur; hauteur] en points, relu en colonne; seule la largeur modifie la disposition (largeur de la colonne d'icônes). | 
| **LineWidth** | met à jour le rendu au prochain rafraîchissement graphique. | Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0. | 
| **Location** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'north', 'south', 'east', 'west', 'northoutside', 'southoutside', 'eastoutside', 'westoutside', 'best', 'none', 'layout', 'manual'. | 
| **NumColumns** | met à jour l'état stocke de l'objet. | Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété. | 
| **NumColumnsMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Orientation** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'vertical', 'horizontal'. | 
| **IconColumnWidth** | met à jour le rendu au prochain rafraîchissement graphique. | Type: text scalar, image array, or empty array. Valeurs prises en charge: [], chemin d'image ou données image. | 
| **IconColumnWidthMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Direction** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'reverse'. | 
| **DirectionMode** | 'auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **Position** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **String** | met à jour le contenu texte affiché. | Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire, tableau de chaînes ou tableau de cellules de vecteurs ligne de caractères. | 
| **TextColor** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **Units** | recalcule la géométrie, les limites ou la disposition. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'. | 
| **Children** | les opérations de parentage mettent le vecteur à jour. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Parent** | change le parent et met à jour Children sur les anciens et nouveaux parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet. | 
| **Visible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **ContextMenu** | attache le menu utilisé par les actions de clic contextuel. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **BeingDeleted** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **CreateFcn** | s'exécute lors de la création de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DeleteFcn** | s'exécute lors de la suppression de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Type** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'. | 
| **Tag** | met à jour l'état stocke de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet. | 
| **UserData** | met à jour l'état stocke de l'objet. | Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: [], tableaux numériques, texte, cellules, structures ou handles. | 
| **Selected** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **HitTest** | inclut ou exclut l'objet des tests de sélection souris. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **PickableParts** | choisit quelles parties visibles ou invisibles peuvent recevoir les clics. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Layout** | met à jour le placement demande au gestionnaire de layout parent. | Type: objet d'options de layout ou valeur vide. Valeurs prises en charge: informations de layout stockées par les gestionnaires parents, y compris le placement en tuile quand l'objet le prend en charge. | 



## 💡 Exemple

Créer l'objet graphique et lister ses propriétés.

```matlab
f = figure('Visible', 'off');
ax = axes('Parent', f);
plot(ax, 1:3, 1:3, 'DisplayName', 'line');
h = legend(ax, {'line'});
names = properties(h);
close(f)
```


## 🔗 Voir aussi

[legend](../../../graphics/3_labels_styling/4_labels_annotations/legend.md), [properties](../../../handle/properties.md), [get](../../../handle/get.md), [set](../../../handle/set.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| --   | Page de propriétés ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
