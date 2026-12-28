#import "../../nelson_help.typ": *

= donutchart properties <graphics:2_graphics_objects.4_properties.nelson.graphics.donutchart.properties>

Propriétés de l'objet graphique donutchart.

== Description

Cette page documente les propriétés visibles retournées par #strong[properties]; pour un objet graphique #strong[donutchart];.

 

#table(
  columns: 3,
  [Propriete], [Action], [Type et valeurs prises en charge], 
  [#strong[CategoryCounts];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[CenterLabel];], [met à jour le libellé dessine au centre du donutchart.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide.], 
  [#strong[CenterLabelFontSize];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[CenterLabelFontSizeMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[ColorOrder];], [modifie les couleurs sélectionnées automatiquement pour les séries suivantes.], [Type: matrice numérique finie. Valeurs prises en charge: matrice RGB m-par-3 avec valeurs dans \[0,1\].], 
  [#strong[Data];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[DataMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[DataVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[Direction];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'normal', 'reverse'.], 
  [#strong[DisplayOrder];], [change l'ordre affiche des groupes ou variables du graphique.], [Type: mot-clé texte ou vecteur d'ordre. Valeurs prises en charge: 'ascend', 'descend' ou vecteur d'indices d'affichage pris en charge par le graphique.], 
  [#strong[EdgeColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value or color mode keyword. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'none', 'flat', 'interp'.], 
  [#strong[ExplodedWedges];], [change les secteurs de piechart ou donutchart dessinés séparés du centre.], [Type: vecteur numérique ou logique. Valeurs prises en charge: valeur vide ou vecteur avec un élément par secteur; les entrées non nulles décalent le secteur correspondant.], 
  [#strong[FaceAlpha];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: numeric scalar or numeric array. Valeurs prises en charge: valeurs dans \[0,1\]; les tableaux doivent correspondre aux données rendues associées.], 
  [#strong[FaceColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value or color mode keyword. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB', 'none', 'flat', 'interp'.], 
  [#strong[FontColor];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: color value. Valeurs prises en charge: 'red'\/'r', 'green'\/'g', 'blue'\/'b', 'cyan'\/'c', 'magenta'\/'m', 'yellow'\/'y', 'black'\/'k', 'white'\/'w', triplet RGB \[r g b\] avec valeurs dans \[0,1\], ou couleur hexadécimale '\#RRGGBB'\/'\#RGB'.], 
  [#strong[FontName];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de police système ou 'FixedWidth'.], 
  [#strong[FontSize];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[FontSizeMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[HandleVisibility];], [contrôle si les fonctions de recherche de handles peuvent trouver l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off', 'callback'.], 
  [#strong[InnerPosition];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[InnerRadius];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[Interpreter];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'tex', 'none'.], 
  [#strong[LabelStyle];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: noms de style définis par cet objet: styles UI, styles de lumière, styles de graphique ou styles de ligne.], 
  [#strong[LabelStyleMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[Labels];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées.], 
  [#strong[LabelsMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[Layout];], [met à jour le placement demande au gestionnaire de layout parent.], [Type: objet d'options de layout ou valeur vide. Valeurs prises en charge: informations de layout stockées par les gestionnaires parents, y compris le placement en tuile quand l'objet le prend en charge.], 
  [#strong[LegendTitle];], [met à jour le titre affiche au-dessus des entrées de légende.], [Type: valeur texte. Valeurs prises en charge: vecteur ligne de caractères, chaîne scalaire ou texte vide.], 
  [#strong[LegendVisible];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[LineWidth];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur supérieure ou égale à 0.], 
  [#strong[Names];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées.], 
  [#strong[NamesMode];], ['auto' laisse Nelson recalculer la propriété associée; 'manual' conserve la valeur affectée.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'auto', 'manual'.], 
  [#strong[NamesVariable];], [met à jour l'état stocké de l'objet.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: texte vide ou nom de variable d'espace de travail\/table.], 
  [#strong[NumDisplayWedges];], [met à jour l'état stocké de l'objet.], [Type: integer scalar or numeric vector. Valeurs prises en charge: entier fini, valeur numérique finie ou vecteur requis par la propriété.], 
  [#strong[OuterPosition];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[Parent];], [change le parent et met à jour Children sur les anciens et nouveaux parents.], [Type: graphics object handle scalar. Valeurs prises en charge: handle parent valide pour la classe de l'objet.], 
  [#strong[Position];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[PositionConstraint];], [recalcule la géométrie, les limites ou la disposition.], [Type: vecteur numérique fini. Valeurs prises en charge: vecteur fini de taille documentée, par exemple \[left bottom width height\], \[x y z\], \[azimuth élévation\] ou \[minor major\].], 
  [#strong[Proportions];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[ShowOthers];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: on\/off value. Valeurs prises en charge: 'on', 'off', true ou false.], 
  [#strong[SourceTable];], [met à jour l'état stocké de l'objet.], [Type: table or empty array. Valeurs prises en charge: \[\] ou table utilisée par les propriétés de nom de variable.], 
  [#strong[StartAngle];], [recalcule la géométrie, les limites ou la disposition.], [Type: scalaire numérique fini. Valeurs prises en charge: valeur scalaire finie.], 
  [#strong[Title];], [met à jour le titre affiche ou l'objet titre associé à l'objet graphique.], [Type: objet texte graphique ou valeur texte, selon la classe d'objet. Valeurs prises en charge: objet texte de titre, vecteur ligne de caractères, chaîne scalaire ou texte vide.], 
  [#strong[Type];], [valeur calculée par Nelson; les opérations graphiques la mettent à jour.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: nom de type en lecture seule, par exemple 'figure', 'axes', 'line' ou 'scatter'.], 
  [#strong[Units];], [recalcule la géométrie, les limites ou la disposition.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'pixels', 'normalized', 'inches', 'centimeters', 'points', 'characters', 'data'.], 
  [#strong[Visible];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: chaîne scalaire ou vecteur ligne de caractères. Valeurs prises en charge: 'on', 'off'.], 
  [#strong[WedgeDisplayData];], [remplace les données et recalcule les limites automatiques qui en dépendent.], [Type: numeric, logical, categorical, string, vector, matrix, or table-derived data. Valeurs prises en charge: \[\] ou données de dimensions compatibles avec l'objet rendu.], 
  [#strong[WedgeDisplayNames];], [met à jour le rendu au prochain rafraîchissement graphique.], [Type: text scalar, string array, or cell array of text. Valeurs prises en charge: texte vide ou étiquettes correspondant aux graduations, catégories, variables, lignes ou valeurs affichées.], 
)

== Exemple

Créer l'objet graphique et lister ses propriétés.

``````matlab
f = figure('Visible', 'off');
h = donutchart(f, [1 2 3]);
names = properties(h);
close(f)
``````


== Voir aussi

#nlink(<graphics:1_plots.6_discrete_data_plots.donutchart>)[donutchart];, #nlink(<handle:properties>)[properties];, #nlink(<handle:get>)[get];, #nlink(<handle:set>)[set];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [--], [Page de propriétés ajoutée.],
)

// Auteur: Allan CORNET
