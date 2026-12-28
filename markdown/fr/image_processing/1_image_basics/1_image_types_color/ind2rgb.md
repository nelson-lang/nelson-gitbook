# ind2rgb

Convertit une image indexée en RGB avec une palette.

## 📝 Syntaxe

- RGB = ind2rgb(X, map)

## 📥 Argument d'entrée

- X - Image indexée. Les tableaux entiers et logiques utilisent des indices en base zéro ; les tableaux double et single utilisent des indices en base un.
- map - Colormap avec au moins trois colonnes.

## 📤 Argument de sortie

- RGB - Image RGB double construite avec les trois premières colonnes de map.

## 📄 Description


Convertit une image indexée en RGB avec les trois premières colonnes d'une palette. Les images indexées entières et logiques utilisent des indices en base zéro. Les images indexées double et single utilisent des indices en base un. Les indices entiers hors de la palette sont bornes a la ligne valide la plus proche. Les images indexées vides renvoient un tableau RGB vide.

## 💡 Exemples

Convertir une image indexée en RGB

```matlab
X=repmat(uint8(0:63),64,1);
v=linspace(0,1,64)'; map=[v 1-v 0.5*ones(64,1)];
RGB=ind2rgb(X,map);
figure; image(RGB); title('Indexed to RGB');
```
<img src="ind2rgb_1.png" align="middle"/>
Borner les indices hors de la palette

```matlab
map=[1 0 0; 0 1 0; 0 0 1];
RGB=ind2rgb([0 1 2 5],map)
```


## 🔗 Voir aussi

[ind2gray](../../../image_processing/1_image_basics/1_image_types_color/ind2gray.md), [rgb2gray](../../../image_processing/1_image_basics/1_image_types_color/rgb2gray.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
