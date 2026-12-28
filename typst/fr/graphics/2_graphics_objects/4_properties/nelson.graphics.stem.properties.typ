#import "../../nelson_help.typ": *

= stem properties <graphics:2_graphics_objects.4_properties.nelson.graphics.stem.properties>

Propriétés de l'objet graphique stem.

== Description

Cette page documente les propriétés visibles retournées par properties pour un objet graphique stem.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[Annotation];], [met à jour les métadonnées d'annotation utilisées par l'inspection d'objet.], [Type: objet d'annotation graphique ou handle vide. Valeurs prises en charge: objet annotation associée à l'élément graphique, ou handle graphique vide.], 
  [#strong[BaseLine];], [stocke l'objet graphique de ligne de base lorsqu'il est associé au trace stem.], [Type: handle d'objet graphique. Valeurs prises en charge: vecteur vide ou handle de ligne de base.], 
  [#strong[BaseValue];], [définit la valeur z de départ des tiges.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini.], 
  [#strong[BeingDeleted];], [Nelson calcule cette valeur; les opérations graphiques la mettent à jour.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'off' ou 'on'.], 
  [#strong[BusyAction];], [contrôle si un callback interruptif est placé en file ou annule.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'queue' ou 'cancel'.], 
  [#strong[ButtonDownFcn];], [s'exécute lorsque l'objet reçoit un événement de bouton souris.], [Type: valeur de callback. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou tableau de cellules de callback.], 
  [#strong[Children];], [les opérations de parentage mettent à jour le vecteur.], [Type: vecteur de handles d'objets graphiques. Valeurs prises en charge: vecteur vide ou handles enfants.], 
  [#strong[Clipping];], [contrôle le decoupage aux limites des axes.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on' ou 'off'.], 
  [#strong[Color];], [définit la couleur des lignes de tige et la couleur de marqueur par défaut.], [Type: valeur de couleur. Valeurs prises en charge: nom court de couleur, triplet RGB avec valeurs dans \[0,1\], ou couleur hexadécimale.], 
  [#strong[ColorMode];], ['auto' laisse Nelson choisir la couleur depuis l'ordre de couleurs des axes; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[ContextMenu];], [attache le menu utilisé par les actions de clic contextuel.], [Type: handle scalaire d'objet graphique. Valeurs prises en charge: \[\] ou handle uicontextmenu.], 
  [#strong[CreateFcn];], [s'exécute lorsque l'objet est créé.], [Type: valeur de callback. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou tableau de cellules de callback.], 
  [#strong[DataTipTemplate];], [met à jour le contenu utilisé pour les infobulles de données interactives.], [Type: objet de modèle d'infobulle ou handle vide. Valeurs prises en charge: modèle d'infobulle détenu par l'élément graphique, ou handle graphique vide.], 
  [#strong[DeleteFcn];], [s'exécute lorsque l'objet est supprimé.], [Type: valeur de callback. Valeurs prises en charge: \[\], handle de fonction, vecteur de caractères, chaîne scalaire ou tableau de cellules de callback.], 
  [#strong[DisplayName];], [définit le libellé utilisé par les légendes et inspecteurs d'objet.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: toute valeur texte.], 
  [#strong[HandleVisibility];], [contrôle si le handle est retourné par les fonctions de recherche de handles.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on' ou 'off'.], 
  [#strong[HitTest];], [contrôle si l'objet peut recevoir les événements souris.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on' ou 'off'.], 
  [#strong[Interruptible];], [contrôle si les callbacks peuvent être interrompus.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on' ou 'off'.], 
  [#strong[LineStyle];], [définit le style des lignes de tige.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: '-', '--', ':', '-.' ou 'none'.], 
  [#strong[LineStyleMode];], ['auto' laisse Nelson choisir le style de ligne; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[LineWidth];], [définit l'épaisseur des lignes de tige.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini non négatif en points.], 
  [#strong[Marker];], [définit le marqueur affiché pour chaque point.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: symboles de marqueur tels que 'o', '+', '\*', '.', 'x', 's', 'd', '^', 'v', '\>', '\<', 'p', 'h' ou 'none'.], 
  [#strong[MarkerEdgeColor];], [définit la couleur du bord des marqueurs.], [Type: valeur de couleur ou texte de mode. Valeurs prises en charge: 'auto', 'none', nom court de couleur, triplet RGB avec valeurs dans \[0,1\], ou couleur hexadécimale.], 
  [#strong[MarkerFaceColor];], [définit la couleur de remplissage des marqueurs.], [Type: valeur de couleur ou texte de mode. Valeurs prises en charge: 'auto', 'none', nom court de couleur, triplet RGB avec valeurs dans \[0,1\], ou couleur hexadécimale.], 
  [#strong[MarkerMode];], ['auto' laisse Nelson choisir le marqueur; 'manual' conserve la valeur affectée.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[MarkerSize];], [définit la taille des marqueurs.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini non négatif en points.], 
  [#strong[Parent];], [définit le parent graphique.], [Type: handle scalaire d'objet graphique. Valeurs prises en charge: handle axes ou hggroup.], 
  [#strong[PickableParts];], [contrôle quelles parties visibles peuvent recevoir les événements souris.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'visible', 'all' ou 'none'.], 
  [#strong[Selected];], [marque l'objet comme sélectionne.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on' ou 'off'.], 
  [#strong[SelectionHighlight];], [contrôle la surbrillance de sélection.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on' ou 'off'.], 
  [#strong[SeriesIndex];], [stocke l'indice de série utilisé avec l'ordre de style des axes.], [Type: scalaire numérique. Valeurs prises en charge: scalaire fini positif.], 
  [#strong[ShowBaseLine];], [contrôle si une ligne de base est affichée lorsque le rendu la prend en charge.], [Type: valeur on\/off. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[SourceTable];], [stocke la table source pour les entrées basées sur table.], [Type: valeur de données de type table ou valeur vide. Valeurs prises en charge: \[\] ou conteneur de données source.], 
  [#strong[Tag];], [stocke un identifiant texte défini par l'utilisateur.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: toute valeur texte.], 
  [#strong[Type];], [identifie le type de l'objet graphique.], [Type: texte scalaire en lecture seule. Valeurs prises en charge: 'stem'.], 
  [#strong[UserData];], [stocke des données définies par l'utilisateur et associées à l'objet.], [Type: toute valeur Nelson. Valeurs prises en charge: toute valeur.], 
  [#strong[Visible];], [contrôle la visibilité de l'objet.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on' ou 'off'.], 
  [#strong[XData];], [définit les coordonnées x des points stem.], [Type: vecteur numérique. Valeurs prises en charge: valeurs numériques finies ou non finies.], 
  [#strong[XDataMode];], ['auto' laisse Nelson générer les données x; 'manual' conserve les données affectées.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[XDataSource];], [stocke l'expression d'espace de travail utilisée comme source de données x.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: toute valeur texte ou ''.], 
  [#strong[XVariable];], [stocke la variable source utilisée pour les données x.], [Type: texte, numérique ou valeur vide. Valeurs prises en charge: nom de variable, indice ou valeur vide.], 
  [#strong[YData];], [définit les coordonnées y des points stem.], [Type: vecteur numérique. Valeurs prises en charge: valeurs numériques finies ou non finies.], 
  [#strong[YDataMode];], ['auto' laisse Nelson générer les données y; 'manual' conserve les données affectées.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[YDataSource];], [stocke l'expression d'espace de travail utilisée comme source de données y.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: toute valeur texte ou ''.], 
  [#strong[YVariable];], [stocke la variable source utilisée pour les données y.], [Type: texte, numérique ou valeur vide. Valeurs prises en charge: nom de variable, indice ou valeur vide.], 
  [#strong[ZData];], [définit les coordonnées z des points stem.], [Type: vecteur numérique. Valeurs prises en charge: valeurs numériques finies ou non finies.], 
  [#strong[ZDataMode];], ['auto' laisse Nelson générer les données z; 'manual' conserve les données affectées.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto' ou 'manual'.], 
  [#strong[ZDataSource];], [stocke l'expression d'espace de travail utilisée comme source de données z.], [Type: texte scalaire ou vecteur ligne de caractères. Valeurs prises en charge: toute valeur texte ou ''.], 
  [#strong[ZVariable];], [stocke la variable source utilisée pour les données z.], [Type: texte, numérique ou valeur vide. Valeurs prises en charge: nom de variable, indice ou valeur vide.], 
)

== Exemple

Inspecter les propriétés stem.

``````matlab
h = stem(1:3);
h3 = stem3([1 2 3; 4 5 6]);
properties(h)
``````


== Voir aussi

#nlink(<graphics:1_plots.6_discrete_data_plots.stem>)[stem];, #nlink(<graphics:1_plots.6_discrete_data_plots.stem3>)[stem3];, #nlink(<handle:properties>)[properties];, #nlink(<handle:get>)[get];, #nlink(<handle:set>)[set];.
