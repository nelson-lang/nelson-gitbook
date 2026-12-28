# imboxfilt

Applique un filtrage par moyenne locale.

## 📝 Syntaxe

- B = imboxfilt(A)
- B = imboxfilt(A, filterSize)
- B = imboxfilt(\_\_, 'Padding', pad)
- B = imboxfilt(\_\_, 'NormalizationFactor', factor)

## 📥 Argument d'entrée

- A - Image 2-D numérique/logique ou image RGB.
- filterSize - Scalaire entier positif ou vecteur à deux éléments. La valeur par défaut est [3 3].
- 'Padding' - Méthode de padding ou valeur scalaire finie de remplissage transmise à imfilter. La valeur par défaut est replicate.
- 'NormalizationFactor' - Scalaire numérique fini multiplié par le noyau de moyenne locale. La valeur par défaut calcule une moyenne locale.

## 📤 Argument de sortie

- B - Image filtrée par moyenne locale.

## 📄 Description


Applique un filtrage par moyenne locale. FilterSize doit contenir des entiers positifs. Par défaut, le filtre calcule une moyenne locale avec un padding par réplication. Utiliser NormalizationFactor égal à 1 pour calculer des sommes locales.

## 💡 Exemples

Appliquer un filtrage par moyenne locale

```matlab
I=peaks(64);
J=imboxfilt(I,[5 5]);
figure; subplot(1,2,1); imagesc(I); title('Input');
subplot(1,2,2); imagesc(J); title('Box filtered');
```
<img src="imboxfilt_1.png" align="middle"/>
Calculer des sommes locales avec padding nul

```matlab
A = [1 2; 3 4];
S = imboxfilt(A, [2 2], 'Padding', 0, 'NormalizationFactor', 1)
```


## 🔗 Voir aussi

[imgaussfilt](../../../image_processing/1_image_basics/3_filtering_edges/imgaussfilt.md), [imfilter](../../../image_processing/1_image_basics/3_filtering_edges/imfilter.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
