# addvars

Ajoute des variables a une table ou a une timetable.

## 📝 Syntaxe

- TB = addvars(TA, X)
- TB = addvars(TA, X1, ... , XN, 'NewVariableNames', names)
- TB = addvars(TA, X, 'Before', varName)
- TB = addvars(TA, X, 'After', varName)

## 📥 Argument d'entrée

- TA - Table ou timetable d'entrée.
- X, X1, ... , XN - Données de variables à ajouter. Chaque variable doit avoir le même nombre de lignes que <b>TA</b>.
- names - Noms des nouvelles variables.
- varName - Variable de référence utilisée avec <b>Before</b> ou <b>After</b>.

## 📤 Argument de sortie

- TB - Table ou timetable avec variables ajoutées.

## 📄 Description


<b>addvars</b> ajoute une ou plusieurs variables et met à jour <b>T.Properties.VariableNames</b>. 

Les nouvelles variables sont ajoutées à la fin par défaut. Utilisez <b>Before</b> ou <b>After</b> pour choisir la position. 

Pour une timetable, les temps des lignes et les propriétés de la timetable sont conservés.

## 💡 Exemples

Ajouter une variable à la fin d'une table

```matlab
T = table([1; 2], 'VariableNames', {'A'});
T = addvars(T, [3; 4], 'NewVariableNames', {'B'})
```
Ajouter une variable avant une variable existante

```matlab
T = table([1; 2], [5; 6], 'VariableNames', {'A', 'C'});
T = addvars(T, [3; 4], 'NewVariableNames', {'B'}, 'Before', 'C')
```


## 🔗 Voir aussi

[table](../../table/1_create_convert_tables/table.md), [movevars](../../table/4_sort_filter_rearrange/movevars.md), [removevars](../../table/4_sort_filter_rearrange/removevars.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
