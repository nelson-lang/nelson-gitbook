# imgaussfilt3

Filtre un volume 3-D avec un noyau gaussien.

## 📝 Syntaxe

- B = imgaussfilt3(A)
- B = imgaussfilt3(A, sigma)
- B = imgaussfilt3(\_\_, 'FilterSize', filterSize)
- B = imgaussfilt3(\_\_, 'Padding', pad)
- B = imgaussfilt3(\_\_, 'FilterDomain', domain)

## 📥 Argument d'entrée

- A - Volume 3-D numérique ou logique. Les volumes numériques complexes sont filtrés en appliquant le même noyau separable aux parties réelle et imaginaire.
- sigma - Écart-type du noyau gaussien. Il peut être un scalaire positif ou un vecteur à trois éléments. La valeur par défaut est 0.5.
- 'FilterSize' - Scalaire impair positif ou vecteur à trois éléments qui définit la taille du noyau. Par défaut, la taille est déduite de sigma.
- 'Padding' - Mode de gestion des bords : 'replicate', 'symmetric', 'circular', ou une valeur scalaire finie de remplissage.
- 'FilterDomain' - Accepte pour compatibilité. L'implémentation courante utilise une convolution separable spatiale.

## 📤 Argument de sortie

- B - Volume 3-D filtre, de même taille que A.

## 📄 Description


Filtre un volume 3-D numérique ou logique avec un noyau gaussien separable. Les volumes numériques complexes sont pris en charge en filtrant de façon cohérente les parties réelle et imaginaire. Sigma peut être scalaire ou un vecteur à trois éléments. Padding peut valoir replicate, symmetric, circular, ou une valeur scalaire finie.

## 💡 Exemple

Lisser un volume 3-D synthetique

```matlab
V = zeros(21, 21, 9);
V(8:14, 8:14, 4:6) = 1;
B = imgaussfilt3(V, 1.0, 'FilterSize', [5 5 5], 'Padding', 0);
B(:, :, 5)
```


## 🔗 Voir aussi

[imgaussfilt](../../../image_processing/1_image_basics/3_filtering_edges/imgaussfilt.md), [imref3d](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/imref3d.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
