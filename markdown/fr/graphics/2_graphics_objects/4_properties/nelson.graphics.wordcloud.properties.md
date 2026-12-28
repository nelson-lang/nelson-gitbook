# wordcloud properties

Propriétés de l'objet graphique wordcloud.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>wordcloud</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Annotation** | met à jour les métadonnées d'annotation utilisées par les outils interactifs. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet annotation associé ou handle graphique vide. | 
| **BeingDeleted** | Nelson calcule cette valeur pendant les opérations graphiques. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **Box** | contrôle si le cadre du graphique est affiché. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement souris. | Type: valeur de callback. Valeurs prises en charge: [], function handle, vecteur de caractères, string scalaire ou tableau de callback. | 
| **Children** | les opérations de parentage mettent à jour ce vecteur. | Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide. | 
| **Color** | définit la couleur par défaut utilisée pour les mots rendus. | Type: valeur de couleur ou matrice de couleurs. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1], couleur hexadécimale ou matrice n-par-3. | 
| **ContextMenu** | associe le menu utilisé par les actions de clic contextuel. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute quand l'objet est créé. | Type: valeur de callback. Valeurs prises en charge: [], function handle, vecteur de caractères, string scalaire ou tableau de callback. | 
| **DeleteFcn** | s'exécute quand l'objet est supprimé. | Type: valeur de callback. Valeurs prises en charge: [], function handle, vecteur de caractères, string scalaire ou tableau de callback. | 
| **DisplayName** | met à jour le libellé utilisé par les légendes et l'identification. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **FontName** | définit la famille de police utilisée pour afficher les mots. | Type: texte. Valeurs prises en charge: nom de police installée comme vecteur de caractères ou string scalaire. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HighlightColor** | définit la couleur utilisée par les mots surlignes. | Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1] ou couleur hexadécimale. | 
| **HitTest** | inclut ou exclut l'objet du test de clic souris. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **InnerPosition** | stocke le rectangle intérieur du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **Layout** | stocke les informations de placement en disposition tuilée. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle d'options de disposition. | 
| **LayoutNum** | sélectionne la variante déterministe de placement. | Type: scalaire numérique fini. Valeurs prises en charge: entiers positifs. | 
| **MaxDisplayWords** | définit le nombre maximal de mots affichés. | Type: scalaire numérique fini. Valeurs prises en charge: entiers non négatifs. | 
| **Parent** | définit le conteneur graphique parent utilisé par l'objet. | Type: handle graphique scalaire. Valeurs prises en charge: handle figure. | 
| **PickableParts** | contrôle si les parties visibles ou toutes les parties peuvent être sélectionnées. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **OuterPosition** | stocke le rectangle extérieur du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **Position** | stocke le rectangle de position du graphique. | Type: vecteur ligne numérique. Valeurs prises en charge: quatre valeurs finies [left bottom width height]. | 
| **PositionConstraint** | choisit le rectangle préserve pendant la disposition. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'outerposition', 'innerposition'. | 
| **Selected** | marque l'objet comme sélectionne ou non. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | contrôle l'affichage des poignées de sélection. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Shape** | définit l'enveloppe de placement des mots. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'oval', 'rectangle'. | 
| **SizeData** | définit les poids numériques utilisés pour dimensionner les mots. | Type: vecteur numérique réel. Valeurs prises en charge: valeurs numériques finies. | 
| **SizeVariable** | stocke la variable de table utilisée pour les tailles des mots. | Type: texte. Valeurs prises en charge: [] ou nom d'une variable de la table source. | 
| **SizePower** | définit l'exposant utilisé pour convertir les poids en tailles de police. | Type: scalaire numérique fini. Valeurs prises en charge: valeurs scalaires positives. | 
| **SourceTable** | stocke la table utilisée pour créer le graphique. | Type: table ou valeur vide. Valeurs prises en charge: [] ou table fournie à wordcloud. | 
| **Tag** | stocke un texte utilisateur pour identifier l'objet. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **Title** | définit le texte du titre du graphique. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **TitleFontName** | définit la famille de police utilisée pour afficher le titre. | Type: texte. Valeurs prises en charge: nom de police installée comme vecteur de caractères ou string scalaire. | 
| **Type** | identifie le type de l'objet graphique. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'wordcloud'. | 
| **Units** | définit les unités des propriétés de position. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'normalized', 'pixels', 'inches', 'centimeters', 'points', 'characters'. | 
| **UserData** | stocke des données utilisateur sur l'objet. | Type: valeur Nelson quelconque. Valeurs prises en charge: toute valeur. | 
| **Visible** | affiche ou masque l'objet. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **WordData** | définit les mots affichés par le graphique. | Type: vecteur string ou vecteur cellule de lignes de caractères. Valeurs prises en charge: textes non vides. | 
| **WordVariable** | stocke la variable de table utilisée pour les mots affichés. | Type: texte. Valeurs prises en charge: [] ou nom d'une variable de la table source. | 



## 💡 Exemple

Inspecter les propriétés de wordcloud.

```matlab
h = wordcloud({'alpha','beta'}, [5 3]);
props = properties(h)
```


## 🔗 Voir aussi

[wordcloud](../../../graphics/1_plots/4_data_distribution_plots/wordcloud.md), [properties](../../../handle/properties.md).