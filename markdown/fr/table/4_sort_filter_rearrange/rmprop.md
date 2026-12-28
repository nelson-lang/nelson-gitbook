# rmprop

Supprime une propriété personnalisée d'une table.

## 📝 Syntaxe

- TB = rmprop(TA, name)

## 📥 Argument d'entrée

- TA - Table d'entrée.
- name - Nom de la propriété personnalisée.

## 📤 Argument de sortie

- TB - Table avec propriété personnalisée supprimée.

## 📄 Description


<b>rmprop</b> supprime une propriété personnalisée de <b>T.Properties.CustomProperties</b>.

## 💡 Exemple

Supprimer une propriété personnalisée

```matlab
T = table([1; 2], 'VariableNames', {'A'});
T = addprop(T, 'Source', 'table');
T.Properties.CustomProperties.Source = 'demo';
T = rmprop(T, 'Source')
```


## 🔗 Voir aussi

[addprop](../../table/4_sort_filter_rearrange/addprop.md), [table](../../table/1_create_convert_tables/table.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
