# movevars

Déplace des variables dans une table.

## 📝 Syntaxe

- TB = movevars(TA, vars, 'Before', location)
- TB = movevars(TA, vars, 'After', location)
- TB = movevars(TA, vars, 'Before', ref)
- TB = movevars(TA, vars, 'After', ref)

## 📥 Argument d'entrée

- TA - Table d'entrée.
- vars - Variables a déplacer, spécifiées par noms, indices ou sélecteurs logiques.
- ref - Variable de référence utilisée avec <b>Before</b> ou <b>After</b>.

## 📤 Argument de sortie

- TB - Table avec variables réordonnées.

## 📄 Description


<b>movevars</b> réordonne les variables d'une table sans changer leurs données. L'emplacement peut être un nom de variable ou un indice de variable.

## 💡 Exemples

Déplacer une variable en première position

```matlab
T = table([1; 2], [3; 4], 'VariableNames', {'A', 'B'});
T = movevars(T, 'B', 'Before', 1)
```
Déplacer une variable après une autre variable

```matlab
T = table([1; 2], [3; 4], [5; 6], 'VariableNames', {'A', 'B', 'C'});
T = movevars(T, 'A', 'After', 'C')
```


## 🔗 Voir aussi

[table](../../table/1_create_convert_tables/table.md), [addvars](../../table/4_sort_filter_rearrange/addvars.md), [renamevars](../../table/4_sort_filter_rearrange/renamevars.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
