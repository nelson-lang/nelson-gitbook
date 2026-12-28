# addpoints

Ajouter des points a une ligne animée.

## 📝 Syntaxe

- addpoints(an, x, y)
- addpoints(an, x, y, z)

## 📥 Argument d'entrée

- an - objet graphique animatedline.
- x, y, z - coordonnées numériques avec le même nombre d'éléments.

## 📄 Description


<b>addpoints</b> ajoute des coordonnées a une ligne animée et rafraîchit la figure parente. 

Si <b>z</b> est omis, des coordonnées z nulles sont stockées. 

La propriété <b>MaximumNumPoints</b> limite les coordonnées stockées et conserve les points les plus récents.

## 💡 Exemple



```matlab
an = animatedline('MaximumNumPoints', 50);
x = linspace(0, 4*pi, 200);
addpoints(an, x, sin(x));
drawnow
```


## 🔗 Voir aussi

[animatedline](../../../graphics/1_plots/8_animation/animatedline.md), [clearpoints](../../../graphics/1_plots/8_animation/clearpoints.md), [getpoints](../../../graphics/1_plots/8_animation/getpoints.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
