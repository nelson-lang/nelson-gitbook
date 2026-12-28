# light properties

Propriétés de l'objet graphique light.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>light</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Annotation** | met à jour les métadonnées d'annotation utilisées par les outils interactifs et l'inspection d'objet. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet d'annotation associée à l'objet graphique, ou handle graphique vide si aucune annotation n'est attachée. | 
| **BeingDeleted** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement bouton souris. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **Children** | les opérations de parentage mettent le vecteur à jour. | Type: graphics object handle vector. Valeurs prises en charge: vecteur vide ou handles enfants. | 
| **Color** | met à jour le rendu au prochain rafraîchissement graphique. | Type: color value. Valeurs prises en charge: 'red'/'r', 'green'/'g', 'blue'/'b', 'cyan'/'c', 'magenta'/'m', 'yellow'/'y', 'black'/'k', 'white'/'w', triplet RGB [r g b] avec valeurs dans [0,1], ou couleur hexadécimale '#RRGGBB'/'#RGB'. | 
| **ContextMenu** | attache le menu utilisé par les actions de clic contextuel. | Type: graphics object handle scalar. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute lors de la création de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **DeleteFcn** | s'exécute lors de la suppression de l'objet. | Type: callback value. Valeurs prises en charge: [], handle de fonction, vecteur de caractères, chaîne scalaire ou cellule callback. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | inclut ou exclut l'objet des tests de sélection souris. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Parent** | change le parent et met à jour Children sur les anciens et nouveaux parents. | Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet. | 
| **PickableParts** | choisit quelles parties visibles ou invisibles peuvent recevoir les clics. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Position** | recalcule la géométrie, les limites ou la disposition. | Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple [left bottom width height], [x y z], [azimuth élévation] ou [minor major]. | 
| **Selected** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Style** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne. | 
| **Tag** | met à jour l'état stocké de l'objet. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou identifiant d'objet. | 
| **Type** | valeur calculée par Nelson; les opérations graphiques la mettent à jour. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'. | 
| **UserData** | met à jour l'état stocké de l'objet. | Type: tableau Nelson. Valeurs prises en charge: toute valeur Nelson: [], tableaux numériques, texte, cellules, structures ou handles. | 
| **Visible** | met à jour le rendu au prochain rafraîchissement graphique. | Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'. | 



## 💡 Exemple

Créer l'objet graphique et lister ses propriétés.

```matlab
f = figure('Visible', 'off');
ax = axes('Parent', f);
h = light(ax);
names = properties(h);
close(f)
```


## 🔗 Voir aussi

[light](../../../graphics/3_labels_styling/3_interactions_camera_lighting/light.md), [properties](../../../handle/properties.md), [get](../../../handle/get.md), [set](../../../handle/set.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| --   | Page de propriétés ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
