# isosurface

Extraire une isosurface depuis des données volumiques.

## 📝 Syntaxe

- isosurface(X, Y, Z, V, isovalue)
- s = isosurface(X, Y, Z, V, isovalue)
- s = isosurface(X, Y, Z, V)
- s = isosurface(V, isovalue)
- s = isosurface(V)
- s = isosurface(..., colors)
- s = isosurface(..., 'noshare')
- s = isosurface(..., 'verbose')
- [faces, vertices] = isosurface(...)
- [faces, vertices, colors] = isosurface(...)

## 📥 Argument d'entrée

- X, Y, Z - Vecteurs de grille ou tableaux 3-D de même taille que V.
- V - Données volumiques 3-D numériques réelles.
- isovalue - Niveau scalaire utilisé pour extraire la surface. Si la valeur est omise, Nelson choisit un niveau depuis les valeurs finies.
- colors - Données de couleur 3-D numériques réelles de même taille que V.

## 📤 Argument de sortie

- s - Structure avec les champs faces et vertices, et facevertexcdata lorsque des données de couleur sont fournies.
- faces, vertices, colors - Connectivité triangulaire, coordonnées des sommets et valeurs de couleur interpolées.

## 📄 Description


<b>isosurface</b> extrait une surface triangulaire ou les données volumiques atteignent une valeur scalaire demandée. Sans argument de sortie, la surface est affichée comme un objet patch dans les axes courants. 

L'option <b>'noshare'</b> ignore la réduction des sommets partagés. L'option <b>'verbose'</b> est acceptée pour compatibilité.

## 💡 Exemple

Afficher une isosurface depuis des données volumiques.

```matlab
[x, y, z] = meshgrid(-2:0.25:2, -2:0.25:2, -2:0.25:2);
v = x.^2 + y.^2 + z.^2;
isosurface(x, y, z, v, 1);
axis equal;
```
<img src="isosurface_1.svg" align="middle"/>


## 🔗 Voir aussi

[patch](../../../graphics/1_plots/7_surfaces_volumes_polygons/patch.md), [slice](../../../graphics/1_plots/7_surfaces_volumes_polygons/slice.md), [contourslice](../../../graphics/1_plots/7_surfaces_volumes_polygons/contourslice.md).