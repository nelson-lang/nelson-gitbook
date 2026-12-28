# fill3

Créer des patchs 3-D remplis.

## 📝 Syntaxe

- fill3(X, Y, Z, C)
- fill3(X1, Y1, Z1, C1, ..., Xn, Yn, Zn, Cn)
- fill3(..., propertyName, propertyValue)
- fill3(ax, ...)
- go = fill3(...)

## 📥 Argument d'entrée

- X - Coordonnées x : vecteur ou matrice.
- Y - Coordonnées y : vecteur ou matrice.
- Z - Coordonnées z : vecteur ou matrice.
- C - Données de couleur ou spécification de couleur.

## 📤 Argument de sortie

- go - Handles graphiques de type patch.

## 📄 Description


<b>fill3</b> crée des polygones remplis en coordonnées 3-D. Chaque groupe d'entrées crée un ou plusieurs objets patch et accepte les propriétés nom-valeur de patch.

## 💡 Exemple



```matlab
x = [0 1 0];
y = [0 0 1];
z = [0 1 0];
fill3(x, y, z, 'red');
view(3)
```
<img src="fill3_1.svg" align="middle"/>


## 🔗 Voir aussi

[fill](../../../graphics/1_plots/7_surfaces_volumes_polygons/fill.md), [patch](../../../graphics/1_plots/7_surfaces_volumes_polygons/patch.md).
<!--
## 👤 Auteur

Allan CORNET
-->
