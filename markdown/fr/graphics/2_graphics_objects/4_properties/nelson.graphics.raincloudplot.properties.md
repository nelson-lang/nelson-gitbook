# raincloudplot properties

Propriétés de l'objet graphique raincloudplot.

## 📄 Description


Cette page documente les propriétés visibles retournées par <b>properties</b> pour un objet graphique <b>raincloudplot</b>. 

| Propriete | Action | Type et valeurs prises en charge | 
| --- | --- | --- | 
| **Annotation** | met à jour les métadonnées d'annotation utilisées par les outils interactifs. | Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet annotation associé ou handle graphique vide. | 
| **BeingDeleted** | Nelson calcule cette valeur pendant les opérations graphiques. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'off', 'on'. | 
| **BusyAction** | contrôle si un callback interrompant est mis en file ou annule. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'queue', 'cancel'. | 
| **ButtonDownFcn** | s'exécute quand l'objet reçoit un événement souris. | Type: valeur de callback. Valeurs prises en charge: [], function handle, vecteur de caractères, string scalaire ou tableau de callback. | 
| **Children** | les opérations de parentage mettent à jour ce vecteur. | Type: vecteur de handles graphiques. Valeurs prises en charge: vecteur vide. | 
| **Clipping** | met à jour le rognage au prochain rafraîchissement graphique. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **ContextMenu** | associe le menu utilisé par les actions de clic contextuel. | Type: handle graphique scalaire. Valeurs prises en charge: [] ou handle uicontextmenu. | 
| **CreateFcn** | s'exécute quand l'objet est créé. | Type: valeur de callback. Valeurs prises en charge: [], function handle, vecteur de caractères, string scalaire ou tableau de callback. | 
| **DataTipTemplate** | met à jour le contenu utilisé par les data tips interactifs. | Type: objet data tip template ou handle vide. Valeurs prises en charge: objet data tip template de l'objet graphique ou handle graphique vide. | 
| **DeleteFcn** | s'exécute quand l'objet est supprimé. | Type: valeur de callback. Valeurs prises en charge: [], function handle, vecteur de caractères, string scalaire ou tableau de callback. | 
| **DensityWidth** | définit la largeur maximale du nuage de pluie en unités des données de groupement. | Type: scalaire numérique fini. Valeurs prises en charge: scalaire fini positif. | 
| **DisplayName** | met à jour le libellé utilisé par les légendes et l'identification. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **EdgeColor** | définit la couleur du contour du nuage; suit FaceColor tant que EdgeColorMode vaut 'auto'. | Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1], couleur hexadécimale ou 'none'. | 
| **EdgeColorMode** | 'auto' fait suivre FaceColor a EdgeColor; 'manual' conserve la valeur affectée. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **FaceAlpha** | définit la transparence du nuage et du remplissage des marqueurs. | Type: scalaire numérique. Valeurs prises en charge: valeurs dans [0,1]. | 
| **FaceColor** | définit la couleur de remplissage du nuage; la valeur par défaut vient de ColorOrder des axes et de SeriesIndex. | Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1], couleur hexadécimale ou 'none'. | 
| **FaceColorMode** | 'auto' prend FaceColor dans ColorOrder des axes; 'manual' conserve la valeur affectée. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **HandleVisibility** | contrôle si les fonctions de recherche de handles peuvent trouver l'objet. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off', 'callback'. | 
| **HitTest** | inclut ou exclut l'objet du test de clic souris. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **Interruptible** | contrôle si un callback en cours peut être interrompu. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **LineWidth** | définit la largeur du contour du nuage et du contour des marqueurs en points. | Type: scalaire numérique fini. Valeurs prises en charge: scalaire fini positif. | 
| **Marker** | définit le symbole des marqueurs de la pluie. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'o', '+', '\*', '.', 'x', 'square', 'diamond', '^', 'v', '>', '<', 'pentagram', 'hexagram', 'none'. | 
| **MarkerEdgeColor** | définit la couleur du contour des marqueurs; suit EdgeColor tant que MarkerEdgeColorMode vaut 'auto'. | Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1], couleur hexadécimale ou 'none'. | 
| **MarkerEdgeColorMode** | 'auto' fait suivre EdgeColor a MarkerEdgeColor; 'manual' conserve la valeur affectée. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **MarkerFaceColor** | définit la couleur de remplissage des marqueurs; suit FaceColor tant que MarkerFaceColorMode vaut 'auto'. | Type: valeur de couleur. Valeurs prises en charge: noms courts de couleur, triplet RGB dans [0,1], couleur hexadécimale ou 'none'. | 
| **MarkerFaceColorMode** | 'auto' fait suivre FaceColor a MarkerFaceColor; 'manual' conserve la valeur affectée. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **MarkerSize** | définit la surface des marqueurs en points au carré. | Type: scalaire numérique fini. Valeurs prises en charge: scalaire fini positif. | 
| **Orientation** | choisit l'alignement du graphique: avec 'horizontal' les valeurs sont le long de l'axe x. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'horizontal', 'vertical'. | 
| **Parent** | définit les axes qui possèdent l'objet. | Type: handle graphique scalaire. Valeurs prises en charge: handle axes ou hggroup. | 
| **PickableParts** | contrôle si les parties visibles ou toutes les parties peuvent être sélectionnées. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'visible', 'all', 'none'. | 
| **Selected** | marque l'objet comme sélectionne ou non. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SelectionHighlight** | contrôle l'affichage des poignées de sélection. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **SeriesIndex** | choisit la ligne de ColorOrder des axes utilisée par les couleurs automatiques. | Type: scalaire numérique positif. Valeurs prises en charge: entier positif. | 
| **SourceTable** | stocke la table utilisée pour créer le graphique. | Type: table ou valeur vide. Valeurs prises en charge: [] ou table fournie à raincloudplot. | 
| **Tag** | stocke un texte utilisateur pour identifier l'objet. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **Type** | identifie le type de l'objet graphique. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'raincloudplot'. | 
| **UserData** | stocke des données utilisateur sur l'objet. | Type: valeur Nelson quelconque. Valeurs prises en charge: toute valeur. | 
| **Visible** | affiche ou masque l'objet. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'on', 'off'. | 
| **XData** | définit les données de groupement utilisées pour placer les nuages de pluie. | Type: vecteur numérique réel. Valeurs prises en charge: valeurs numériques finies; les valeurs non finies sont ignorées pour le dessin. | 
| **XDataMode** | 'auto' quand les positions viennent d'une table ou des valeurs par défaut; 'manual' quand XData est affecté. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **XVariable** | stocke le nom de variable de table utilisé pour les données x. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 
| **YData** | définit les données de l'échantillon. | Type: vecteur numérique réel. Valeurs prises en charge: valeurs numériques finies; les valeurs non finies sont ignorées pour le dessin. | 
| **YDataMode** | 'auto' quand l'échantillon vient d'une table; 'manual' quand YData est affecté. | Type: texte scalaire ou vecteur de caractères. Valeurs prises en charge: 'auto', 'manual'. | 
| **YVariable** | stocke le nom de variable de table utilisé pour l'échantillon. | Type: texte. Valeurs prises en charge: vecteur de caractères ou string scalaire. | 



## 💡 Exemple

Inspecter les propriétés de raincloudplot.

```matlab
r = raincloudplot(randn(50, 1));
props = properties(r)
```


## 🔗 Voir aussi

[raincloudplot](../../../graphics/1_plots/4_data_distribution_plots/raincloudplot.md), [properties](../../../handle/properties.md).