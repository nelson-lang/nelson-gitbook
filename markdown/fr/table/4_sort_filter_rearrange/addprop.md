# addprop

Ajoute une propriété personnalisée a une table.

## 📝 Syntaxe

- TB = addprop(TA, name, type)

## 📥 Argument d'entrée

- TA - Table d'entrée.
- name - Nom de la propriété personnalisée.
- type - Type de propriété personnalisée : <b>'table'</b> ou <b>'variable'</b>.

## 📤 Argument de sortie

- TB - Table avec propriété personnalisée ajoutée.

## 📄 Description


<b>addprop</b> ajoute une propriété personnalisée dans <b>T.Properties.CustomProperties</b>. Le type suit les propriétés personnalisées de table: <b>'table'</b> ou <b>'variable'</b>.

## 💡 Exemple

Ajouter une propriété personnalisée

```matlab
T = table([1; 2], 'VariableNames', {'A'});
T = addprop(T, 'Source', 'table');
T.Properties.CustomProperties.Source = 'demo';
T.Properties.CustomProperties.Source
```


## 🔗 Voir aussi

[rmprop](../../table/4_sort_filter_rearrange/rmprop.md), [table](../../table/1_create_convert_tables/table.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
