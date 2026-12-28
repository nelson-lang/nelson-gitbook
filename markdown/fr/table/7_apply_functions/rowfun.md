# rowfun

Applique une fonction aux lignes d'une table.

## 📝 Syntaxe

- R = rowfun(fun, T)
- R = rowfun(fun, T, 'InputVariables', vars)

## 📥 Argument d'entrée

- fun - Fonction.
- T - Table d'entrée.

## 📤 Argument de sortie

- R - Résultat sous forme de table, tableau ou cellule selon OutputFormat.

## 📄 Description


<b>rowfun</b> applique une fonction à chaque ligne avec les variables sélectionnées comme entrées.

## 💡 Exemple



```matlab
T = table([1; 2], [10; 20], 'VariableNames', {'X', 'Y'});
R = rowfun(@(x, y) x + y, T, 'InputVariables', {'X', 'Y'}, 'OutputVariableNames', 'Sum')
```


## 🔗 Voir aussi

[varfun](../../table/7_apply_functions/varfun.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
