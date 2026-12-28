# camlight

Crée ou positionne une lumière par rapport à la caméra.

## 📝 Syntaxe

- camlight()
- camlight('headlight')
- camlight('left')
- camlight('right')
- camlight(az, el)
- go = camlight(...)

## 📄 Description


<b>camlight</b> place une lumière infinie depuis la caméra courante ou une position angulaire.

## 💡 Exemple



```matlab

surf(peaks(30), 'EdgeColor', 'none', 'FaceLighting', 'gouraud');
camlight('headlight');
material('shiny');
view(35, 28);

```
<img src="camlight_1.svg" align="middle"/>


## 🔗 Voir aussi

[light](../../../graphics/3_labels_styling/3_interactions_camera_lighting/light.md), [lightangle](../../../graphics/3_labels_styling/3_interactions_camera_lighting/lightangle.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
