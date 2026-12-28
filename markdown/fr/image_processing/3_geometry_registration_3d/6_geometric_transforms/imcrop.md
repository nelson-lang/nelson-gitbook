# imcrop

Rogne une image avec un rectangle.

## 📝 Syntaxe

- J = imcrop(I)
- J = imcrop(I, rect)

## 📥 Argument d'entrée

- I - Image d'entrée en niveaux de gris ou RGB.
- rect - Rectangle de rognage [x y width height] avec largeur et hauteur non négatives.

## 📤 Argument de sortie

- J - Image rognée. Sans rect, l'image d'entrée est renvoyée inchangée.

## 📄 Description


Rogne une image avec un rectangle [x y width height]. Le rectangle doit être un vecteur numérique a 4 éléments avec une largeur et une hauteur non négatives.

## 💡 Exemple

Rogner une image

```matlab
I=peaks(64);
J=imcrop(I,[16 16 31 31]);
figure; subplot(1,2,1); imagesc(I); title('Input');
subplot(1,2,2); imagesc(J); title('Crop');
```
<img src="imcrop_1.png" align="middle"/>


## 🔗 Voir aussi

[imresize](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/imresize.md), [imrotate](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/imrotate.md), [imtranslate](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/imtranslate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
