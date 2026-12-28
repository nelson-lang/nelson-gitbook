# affine2d

Crée une structure de transformation affine 2-D.

## 📝 Syntaxe

- tform = affine2d()
- tform = affine2d(T)

## 📥 Argument d'entrée

- T - Matrice affine 3-by-3 ou 2-by-3, finie et non singulière, en convention vecteur ligne. La dernière colonne doit être [0; 0; 1] après expansion. Si elle est omise, la transformation identité est retournée.

## 📤 Argument de sortie

- tform - Structure avec les champs Type, Dimensionality et T, utilisable avec imwarp.

## 📄 Description


Crée une structure de transformation affine 2-D contenant une matrice T en convention vecteur ligne. La structure peut être passée à imwarp.

## 💡 Exemple

Translate une image avec une transformation affine

```matlab
I=zeros(64,64); I(22:38,22:38)=1;
tform=affine2d([1 0 0;0 1 0;12 6 1]);
J=imwarp(I,tform,'Interpolation','nearest');
figure; subplot(1,2,1); imagesc(I); title('Input');
subplot(1,2,2); imagesc(J); title('Affine');
```
<img src="affine2d_1.png" align="middle"/>


## 🔗 Voir aussi

[projective2d](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/projective2d.md), [affine3d](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/affine3d.md), [imwarp](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/imwarp.md), [fitgeotrans](../../../image_processing/3_geometry_registration_3d/6_geometric_transforms/fitgeotrans.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
