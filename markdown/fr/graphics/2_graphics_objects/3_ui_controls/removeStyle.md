# removeStyle

Retire des styles d'une table.

## 📝 Syntaxe

- removeStyle(t)
- removeStyle(t, orderNumbers)

## 📥 Argument d'entrée

- t - une uitable.
- orderNumbers - un entier positif ou un vecteur d'entiers positifs : des lignes de <b>StyleConfigurations</b>.

## 📄 Description


<b>removeStyle(t)</b> retire tous les styles ajoutés par <b>addStyle</b>. 

<b>removeStyle(t, orderNumbers)</b> retire les styles de ces lignes de <b>t.StyleConfigurations</b>. Les styles restants gardent leur ordre et sont renumérotés à partir de 1. 

Un numéro d'ordre supérieur au nombre de styles provoque une erreur.

## 💡 Exemple



```matlab
f = figure('Position', [100 100 420 180]);
t = uitable(f, 'Data', magic(4), 'Position', [10 10 400 160]);
addStyle(t, uistyle('BackgroundColor', 'y'), 'row', 2);
addStyle(t, uistyle('FontWeight', 'bold'), 'column', 1);
removeStyle(t, 1);
height(t.StyleConfigurations)
removeStyle(t);
height(t.StyleConfigurations)
```


## 🔗 Voir aussi

[addStyle](../../../graphics/2_graphics_objects/3_ui_controls/addStyle.md), [uistyle](../../../graphics/2_graphics_objects/3_ui_controls/uistyle.md), [uitable](../../../graphics/2_graphics_objects/3_ui_controls/uitable.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
