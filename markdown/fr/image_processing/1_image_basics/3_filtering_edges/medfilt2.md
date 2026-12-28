# medfilt2

Applique un filtrage median 2D.

## 📝 Syntaxe

- B = medfilt2(A)
- B = medfilt2(A, [m n])
- B = medfilt2(A, [m n], padopt)

## 📥 Argument d'entrée

- A - Image 2-D numérique ou logique.
- [m n] - Scalaire entier positif ou taille de voisinage a deux éléments. La valeur par défaut est [3 3].
- padopt - Option de padding : zéros, indexed, symmetric ou replicate.

## 📤 Argument de sortie

- B - Image filtrée par médiane, avec preservation de la classe d'entrée.

## 📄 Description


Applique un filtrage median 2D. Le padding par défaut utilise des zéros. Les options de padding incluent zéros, indexed, symmetric et replicate. Les options textuelles sont insensibles à la casse.

## 💡 Exemple

Appliquer un filtrage median

```matlab
I=peaks(64);
I(16:4:48,16:4:48)=8;
J=medfilt2(I,[3 3]);
figure; subplot(1,2,1); imagesc(I); title('Input');
subplot(1,2,2); imagesc(J); title('Median filtered');
```
<img src="medfilt2_1.png" align="middle"/>


## 🔗 Voir aussi

[imfilter](../../../image_processing/1_image_basics/3_filtering_edges/imfilter.md), [imgaussfilt](../../../image_processing/1_image_basics/3_filtering_edges/imgaussfilt.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
