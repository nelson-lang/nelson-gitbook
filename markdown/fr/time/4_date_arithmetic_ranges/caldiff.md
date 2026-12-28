# caldiff

Renvoie les différences calendaires entre valeurs datetime adjacentes.

## 📝 Syntaxe

- c = caldiff(t)
- c = caldiff(t, components)
- c = caldiff(t, components, dim)
- c = caldiff(t, components, 'ArithmeticMethod', method)

## 📥 Argument d'entrée

- inputs - Un tableau datetime, un sélecteur optionnel de composants et une dimension optionnelle.

## 📤 Argument de sortie

- output - Un tableau calendarDuration avec un élément de moins selon la dimension choisie.

## 📄 Description


Renvoie les différences calendaires entre valeurs datetime adjacentes. 

caldiff calcule les différences adjacentes par paires en déléguant chaque intervalle a between. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion. 

<b>ArithmeticMethod</b> ('default', 'endofmonth' avec le seul composant 'months', 'endofquarter' avec le seul composant 'quarters') compte les mois ou trimestres en gardant les fins de mois ou de trimestre, et devient la méthode arithmétique du résultat (voir <b>calendarDuration</b>).

## 💡 Exemple

Utilisation de base.

```matlab
t = [datetime(2024,1,1), datetime(2024,2,1), datetime(2024,4,1)]
c = caldiff(t, 'months')
split(c, 'months')

```


## 🔗 Voir aussi

[datetime](../../time/1_create_date_time_arrays/datetime.md), [duration](../../time/2_duration_calendar_duration/duration.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
