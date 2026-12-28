# donutchart

Objet graphique en anneau.

## 📝 Syntaxe

- donutchart(data)
- donutchart(data, names)
- donutchart(fig, ...)
- donutchart(..., propertyName, propertyValue)
- d = donutchart(...)

## 📥 Argument d'entrée

- data - Vecteur numérique des valeurs des secteurs.
- names - Tableau de chaînes, chaîne de caractères ou cellule de chaînes utilisée comme noms des secteurs.
- fig - Figure parente.
- propertyName - Nom de propriété du graphique.
- propertyValue - Valeur assignée à la propriété nommée.

## 📤 Argument de sortie

- d - Objet graphique donutchart.

## 📄 Description


<b>donutchart(data)</b> crée un objet graphique en anneau dans la figure courante. 

<b>InnerRadius</b> contrôle le rayon du trou comme fraction du rayon externe. <b>CenterLabel</b> affiche un texte au centre de l'anneau. 

Voir [proprietes de donutchart](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.donutchart.properties.md) pour la liste complète des propriétés.

## 💡 Exemples

Graphique en anneau avec texte central.

```matlab
figure('Color', [1 1 1]);
d = donutchart([4 3 2], ["A", "B", "C"], 'CenterLabel', '9');
```
<img src="donutchart_1.svg" align="middle"/>
Rayon interne et couleurs personnalisés.

```matlab
figure('Color', [1 1 1]);
d = donutchart([5 4 3 2], 'InnerRadius', 0.35, 'FaceAlpha', 0.75, ...
  'ColorOrder', [0.8 0.2 0.2; 0.2 0.7 0.3; 0.2 0.4 0.8]);
```
<img src="donutchart_2.svg" align="middle"/>


## 🔗 Voir aussi

[proprietes de donutchart](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.donutchart.properties.md), [piechart](../../../graphics/1_plots/6_discrete_data_plots/piechart.md), [pie](../../../graphics/1_plots/6_discrete_data_plots/pie.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
