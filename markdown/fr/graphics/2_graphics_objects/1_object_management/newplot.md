# newplot

Préparer la création d'un nouveau graphique.

## 📝 Syntaxe

- go = newplot()
- go = newplot(ax)

## 📥 Argument d'entrée

- ax - Figure ou axes spécifiés plutôt que la figure et les axes courants.

## 📤 Argument de sortie

- go - Objet graphique : type axes.

## 📄 Description


<b>newplot</b> prépare une figure et des axes pour les commandes graphiques. 

La propriété <b>NextPlot</b> des axes choisit ce qui est préparé : 

'add' garde les axes et leurs enfants tels quels. 

'replacechildren' supprime les enfants des axes et garde leurs propriétés. 

'replace' supprime les enfants des axes et remet toutes leurs propriétés, sauf Position et Units, à leur valeur par défaut. Sur des axes à deux règles y, seul le côté actif est vidé. 

'replaceall' supprime les enfants des axes et remet toutes leurs propriétés, sauf Position et Units, à leur valeur par défaut, des deux côtés pour des axes à deux règles y. 

Les fonctions de tracé comme plot, bar ou surf appellent <b>newplot</b> : une propriété fixée sur les axes avant le tracé (taille de police, grille, étiquette Tag) est remise à sa valeur par défaut par le tracé, sauf si NextPlot vaut 'add' ou 'replacechildren'. Fixez-la après le tracé. 

Un tracé sur des axes dont NextPlot vaut 'replace' active aussi leur cadre (Box). Avec 'replacechildren' ou 'add', Box n'est pas modifié. 

Pour garder un style d'axes d'un tracé à l'autre, fixez des valeurs par défaut sur la figure, sur un panneau ou sur la racine, avec des noms de la forme Default<i>Type</i><i>Propriété</i> (par exemple 'DefaultAxesColor') : des axes créés ou remis à zéro prennent la valeur par défaut du conteneur le plus proche, puis celle de la racine. Une couleur par défaut est conservée quand le thème de la figure change. La valeur 'remove' supprime une valeur par défaut.

## 💡 Exemples



```matlab
h = newplot()
```
Un style d'axes sombre conservé par le tracé

```matlab
bg = [0.08 0.09 0.11];
f = figure('Color', bg);
set(f, 'DefaultAxesColor', bg, 'DefaultAxesXColor', [0.6 0.6 0.6], 'DefaultAxesYColor', [0.6 0.6 0.6]);
ax = axes('Parent', f);
plot(ax, 1:10, rand(1, 10));
get(ax, {'Color', 'XColor', 'YColor'})
```


## 🔗 Voir aussi

[plot](../../../graphics/1_plots/1_line_plots/plot.md), [figure](../../../graphics/2_graphics_objects/1_object_management/figure.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
