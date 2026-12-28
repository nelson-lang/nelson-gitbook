# smooth3

Lisser des données 3-D.

## 📝 Syntaxe

- W = smooth3(V)
- W = smooth3(V, method)
- W = smooth3(V, method, windowSize)
- W = smooth3(V, method, windowSize, sd)

## 📥 Argument d'entrée

- V - Données volumiques 3-D réelles numériques ou logiques.
- method - Méthode de lissage : 'box' ou 'gaussian'. La valeur par défaut est 'box'.
- windowSize - Scalaire entier impair positif ou vecteur à trois éléments. La valeur par défaut est [3 3 3].
- sd - Écart type positif pour la méthode gaussian. La valeur par défaut est 0.65.

## 📤 Argument de sortie

- W - Tableau double lisse de même taille que V.

## 📄 Description


<b>smooth3</b> lisse des données volumiques avec un noyau 3-D separable box ou gaussian et des valeurs de bord répliquées.

## 💡 Exemple

Lisser un petit volume avec un noyau gaussian.

```matlab
V = rand(10, 10, 10);
W = smooth3(V, 'gaussian', 5);
```


## 🔗 Voir aussi

[isosurface](../../../graphics/1_plots/7_surfaces_volumes_polygons/isosurface.md), [isonormals](../../../graphics/1_plots/7_surfaces_volumes_polygons/isonormals.md), [patch](../../../graphics/1_plots/7_surfaces_volumes_polygons/patch.md).