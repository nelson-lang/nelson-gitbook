# uistyle

Crée un style pour les cellules d'une table.

## 📝 Syntaxe

- s = uistyle()
- s = uistyle(propertyName, propertyValue, ...)

## 📥 Argument d'entrée

- propertyName, propertyValue - paires nom-valeur qui fixent les propriétés du style (noms insensibles à la casse), ou une structure scalaire avec ces champs.

## 📤 Argument de sortie

- s - un objet uistyle.

## 📄 Description


<b>s = uistyle(...)</b> crée un style que <b>addStyle</b> applique à des cellules, des lignes, des colonnes ou à toute une <b>uitable</b>. Une propriété vide laisse en place la valeur de la table. 

Propriétés : 

- <b>BackgroundColor</b> : couleur de la cellule, en triplet RGB, en code hexadécimal comme '#FF8800', en nom de couleur comme 'red' ou 'r', ou <b>[]</b>. Elle est stockée en triplet RGB de doubles. 
- <b>FontColor</b> : couleur du texte, sous les mêmes formes que <b>BackgroundColor</b>. 
- <b>FontWeight</b> : 'normal', 'bold' ou ''. 
- <b>FontAngle</b> : 'normal', 'italic' ou ''. 
- <b>FontName</b> : un nom de police ou ''. 
- <b>HorizontalAlignment</b> : 'left', 'center', 'right' ou ''. 
- <b>HorizontalClipping</b> ('left', 'right' ou ''), <b>Icon</b>, <b>IconAlignment</b> ('left', 'center', 'right', 'leftmargin', 'rightmargin' ou '') et <b>Interpreter</b> ('none', 'html', 'latex', 'tex' ou '') : vérifiées et stockées, pas encore dessinées. 

Les valeurs texte sont stockées en vecteurs de caractères minuscules. Un uistyle est une valeur : le modifier après <b>addStyle</b> ne change pas la table. 

L'affichage d'un style liste les propriétés renseignées, ou toutes les propriétés quand aucune ne l'est.

## 💡 Exemple

Les jours de moins de 4 heures d'utilisation en orange.

```matlab
f = figure('Position', [100 100 360 180]);
hours = [6.5; 3.2; 7.1; 2.8; 5.0];
t = uitable(f, 'Data', [(1:5)', hours], 'ColumnName', {'Day', 'Hours'}, 'Position', [10 10 340 160]);
s = uistyle('BackgroundColor', [1 0.65 0], 'FontWeight', 'bold')
addStyle(t, s, 'row', find(hours < 4));
```


## 🔗 Voir aussi

[addStyle](../../../graphics/2_graphics_objects/3_ui_controls/addStyle.md), [removeStyle](../../../graphics/2_graphics_objects/3_ui_controls/removeStyle.md), [uitable](../../../graphics/2_graphics_objects/3_ui_controls/uitable.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
