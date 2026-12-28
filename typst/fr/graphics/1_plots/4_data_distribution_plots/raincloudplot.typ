#import "../../nelson_help.typ": *

= raincloudplot <graphics:1_plots.4_data_distribution_plots.raincloudplot>

Visualiser des données numériques groupées avec des graphiques en nuage de pluie.

== Syntaxe

- #raw("raincloudplot(ydata)");
- #raw("raincloudplot(xgroupdata, ydata)");
- #raw("raincloudplot(tbl, yvar)");
- #raw("raincloudplot(tbl, xvar, yvar)");
- #raw("raincloudplot(..., propertyName, propertyValue)");
- #raw("raincloudplot(ax, ...)");
- #raw("r = raincloudplot(...)");

== Argument d'entrée

/ ydata: données de l'échantillon: vecteur ou matrice numérique. Une matrice crée un nuage de pluie par colonne.
/ xgroupdata: données de groupement positionnel: vecteur numérique ou categorical ayant le même nombre d'éléments que ydata, ou matrice de même taille que ydata. Un nuage de pluie est dessine pour chaque valeur unique.
/ tbl: table ou timetable contenant les données.
/ yvar: variables de table contenant l'échantillon numérique: noms, indices numériques ou sélecteur logique.
/ xvar: variables de table contenant les données de groupement numériques ou categorical.
/ ax: axes cibles (par défaut: axes courants).
/ DensityWidth: scalaire positif: largeur maximale d'un nuage de pluie en unités des données de groupement (par défaut: 0.9).
/ Orientation: 'horizontal' (par défaut) ou 'vertical'. Avec 'horizontal', les valeurs de l'échantillon sont le long de l'axe x et les groupes le long de l'axe y.

== Argument de sortie

/ r: objet graphique raincloudplot, ou vecteur colonne d'objets: un par colonne d'une matrice, ou un par variable de table dans xvar ou yvar (celle qui en contient le plus).

== Description

#strong[raincloudplot]; visualise la distribution empirique d'un échantillon ainsi que les valeurs elles-mêmes. Une moitié du graphique est un demi-violon (le nuage) qui montre une estimation par noyau de la densité; l'autre moitié est un essaim de marqueurs (la pluie), un marqueur par valeur, éloignés de la ligne de base du nuage pour éviter qu'ils se superposent.

 Avec l'orientation horizontale par défaut, le nuage est dessine au-dessus de la position du groupe et la pluie en dessous. Avec l'orientation verticale, le nuage est dessine à droite de la position du groupe et la pluie à gauche.

 L'estimation de densité par noyau est celle utilisée par #strong[violinplot];. Les largeurs des nuages de tous les groupes d'un objet sont mises à l'échelle ensemble de sorte que le nuage le plus large atteigne la moitié de #strong[DensityWidth];. L'étalement de la pluie suit la densité locale.

 Chaque objet a sa propre couleur: #strong[FaceColor]; est pris dans #strong[ColorOrder]; des axes selon #strong[SeriesIndex];, qui suit l'ordre de création dans les axes. #strong[EdgeColor];, #strong[MarkerFaceColor]; et #strong[MarkerEdgeColor]; suivent #strong[FaceColor]; tant que leur mode vaut 'auto'.

 Les données de groupement categorical sont placées a des positions entières consécutives étiquetées par le nom des catégories. Quand plusieurs variables de table servent de données de groupement, les catégories de même nom partagent la même position.

 La page #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.raincloudplot.properties>)[proprietes raincloudplot]; liste les propriétés d'objet prises en charge.


== Exemples

Nuages de pluie de données groupées.

``````matlab
rng(0);
ydata = randn(100, 1);
xgroupdata = categorical(repelem(["group1"; "group2"; "group3"], [20, 50, 30]));
raincloudplot(xgroupdata, ydata)
``````


#align(center)[#image("raincloudplot_1.svg")]
Nuages de pluie superposés avec des couleurs choisies.

``````matlab
figure
hold on
r1 = raincloudplot(80 + 8 * randn(40, 1));
r2 = raincloudplot(75 + 6 * randn(60, 1));
r1.FaceColor = "g";
r2.FaceColor = "m";
legend("Smoker", "Nonsmoker")
``````

Nuages de pluie à partir de variables de table.

``````matlab
X1 = categorical(repelem(["group1"; "group2"], [90, 10]));
X3 = categorical(repelem(["group3"; "group4"], [25, 75]));
tbl = table(X1, X3, randn(100, 1), randn(100, 1) + 5, 'VariableNames', {'X1', 'X3', 'Y1', 'Y2'});
figure
raincloudplot(tbl, ["X1", "X3"], ["Y1", "Y2"])
``````


== Voir aussi

#nlink(<graphics:1_plots.4_data_distribution_plots.violinplot>)[violinplot];, #nlink(<graphics:1_plots.4_data_distribution_plots.swarmchart>)[swarmchart];, #nlink(<graphics:1_plots.4_data_distribution_plots.boxchart>)[boxchart];, #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.raincloudplot.properties>)[proprietes raincloudplot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
