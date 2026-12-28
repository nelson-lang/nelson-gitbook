# slice

Afficher des coupes orthogonales dans des données volumiques.

## 📝 Syntaxe

- slice(V, xs, ys, zs)
- slice(V, XI, YI, ZI)
- slice(X, Y, Z, V, xs, ys, zs)
- slice(X, Y, Z, V, XI, YI, ZI)
- slice(..., method)
- slice(parent, ...)
- h = slice(...)

## 📥 Argument d'entrée

- V - Données volumiques numériques 3-D.
- X, Y, Z - Coordonnées ou vecteurs de grille du volume.
- xs, ys, zs - Positions de coupe selon les axes x, y et z. Utiliser [] pour ignorer un axe.
- XI, YI, ZI - Tableaux définissant une surface de coupe dans le volume.
- method - Méthode d'interpolation : 'linear', 'nearest' ou 'cubic'. La valeur par défaut est 'linear'.

## 📤 Argument de sortie

- h - Handles des surfaces créées pour les coupes.

## 📄 Description


<b>slice</b> échantillonne des données volumiques sur les plans demandes ou sur une surface demandée et affiche chaque résultat comme une surface colorée.

## 💡 Exemple

Afficher deux coupes dans un volume.

```matlab
[x, y, z] = meshgrid(-2:2, -2:2, -2:2);
v = x.^2 + y.^2 + z.^2;
slice(x, y, z, v, 0, [], 0);
```
<img src="slice_1.svg" align="middle"/>


## 🔗 Voir aussi

[surface](../../../graphics/1_plots/7_surfaces_volumes_polygons/surface.md), [contourslice](../../../graphics/1_plots/7_surfaces_volumes_polygons/contourslice.md).