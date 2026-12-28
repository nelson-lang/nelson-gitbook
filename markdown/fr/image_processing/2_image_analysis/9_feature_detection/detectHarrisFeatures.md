# detectHarrisFeatures

Détecte les coins de Harris.

## 📝 Syntaxe

- points = detectHarrisFeatures(I)
- points = detectHarrisFeatures(I, Name, Value)

## 📥 Argument d'entrée

- I - Image d'entrée en niveaux de gris ou RGB.

## 📤 Argument de sortie

- points - Structure avec les champs Location, Metric et Count.

## 📄 Description


detectHarrisFeatures calcule une métrique de coins Harris, conserve les maxima locaux, les trié par force de métrique et retourne leurs coordonnées image. Les options prises en charge sont MinQuality, FilterSize, SensitivityFactor et ROI.

## 💡 Exemple

Détecter les coins dans une image carrée

```matlab
I=zeros(64,64); I(18:46,18:46)=1;
points=detectHarrisFeatures(I,'MinQuality',0.05);
figure; imagesc(I); axis image; hold on;
plot(points.Location(:,1),points.Location(:,2),'r+'); title('Points Harris');
```
<img src="detectHarrisFeatures_1.png" align="middle"/>


## 🔗 Voir aussi

[cornermetric](../../../image_processing/2_image_analysis/9_feature_detection/cornermetric.md), [detectFASTFeatures](../../../image_processing/2_image_analysis/9_feature_detection/detectFASTFeatures.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
