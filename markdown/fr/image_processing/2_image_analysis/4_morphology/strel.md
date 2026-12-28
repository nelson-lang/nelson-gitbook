# strel

Crée un élément structurant.

## 📝 Syntaxe

- SE = strel(nhood)
- SE = strel('arbitrary', nhood)
- SE = strel(shape, size)
- SE = strel('disk', radius, n)
- SE = strel('diamond', radius)
- SE = strel('octagon', radius)
- SE = strel('line', len, deg)
- SE = strel('cube', n)
- SE = strel('cuboid', [m n p])
- SE = strel('sphere', radius)

## 📥 Argument d'entrée

- nhood - Voisinage logique pour un élément structurant arbitraire.
- shape - Nom de forme : 'arbitrary', 'square', 'rectangle', 'line', 'disk', 'diamond', 'octagon', 'cube', 'cuboid' ou 'sphere'.
- size - Scalaire positif ou vecteur de taille utilisé par les formes square, rectangle, cube ou cuboid.
- radius - Rayon entier non négatif utilisé par les formes disk, diamond, octagon et sphère.
- len - Longueur entière positive utilisée par la forme line.
- deg - Angle de ligne en degrés.
- n - Nombre optionnel de décomposition du disque, accepte comme 0, 4, 6 ou 8.

## 📤 Argument de sortie

- SE - Structure d'élément structurant avec les champs type et nhood.

## 📄 Description


Crée un élément structurant plat. Les formes 2-D prises en charge incluent arbitrary, square, rectangle, line, disk, diamond et octagon. Les formes 3-D prises en charge incluent arbitrary, cube, cuboid et sphère. L argument optionnel n de disk peut valoir 0, 4, 6 ou 8; Nelson renvoie actuellement le voisinage disk exact. Le rayon octagon doit être un multiple non négatif de 3.

## 💡 Exemples

Afficher un élément structurant

```matlab
SE=strel('disk',8);
figure; imagesc(SE.nhood); g=linspace(0,1,64)'; colormap([g g g]); title('Structuring element');
```
<img src="strel_1.png" align="middle"/>
Créer des voisinages diamond et arbitraire

```matlab
D = strel('diamond', 1);
A = strel([0 1 0; 1 1 1; 0 1 0])
```
Créer un voisinage sphère 3-D

```matlab
SE = strel('sphere', 1);
sum(SE.nhood(:))
```


## 🔗 Voir aussi

[imdilate](../../../image_processing/2_image_analysis/4_morphology/imdilate.md), [imerode](../../../image_processing/2_image_analysis/4_morphology/imerode.md), [imopen](../../../image_processing/2_image_analysis/4_morphology/imopen.md), [imclose](../../../image_processing/2_image_analysis/4_morphology/imclose.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
