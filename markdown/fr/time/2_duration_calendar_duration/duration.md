# duration

Crée des durées de temps écoule.

## 📝 Syntaxe

- d = duration(h, m, s)
- d = duration(h, m, s, ms)
- d = duration(text)
- d = duration(text, 'InputFormat', fmt)
- d = duration(x)

## 📥 Argument d'entrée

- inputs - Heures, minutes, secondes, millisecondes optionnelles, texte de durée ou matrice numérique N par 3.

## 📤 Argument de sortie

- output - Un tableau duration contenant des secondes écoulées et un format d affichage.

## 📄 Description


Crée des durées de temps écoule. 

Le constructeur accepte des composants numériques et des textes séparés par deux-points. Utilisez hours, minutes, seconds, milliseconds, days et years pour construire ou convertir par unité. 

<b>string</b> renvoie le texte affiche de chaque élément et <b><missing></b> pour une durée <b>NaN</b> ; l'affichage, <b>char</b> et <b>cellstr</b> conservent le texte NaN (<b>cellstr(d, fmt)</b> utilise le format <b>fmt</b>). <b>duration(missing)</b>, et l'affectation de <b>missing</b> dans un tableau duration, donnent <b>NaN</b>. 

<b>duration.empty(m, n, ...)</b> renvoie un tableau duration vide. Une comparaison avec <b>missing</b> est fausse (<b>~=</b> est vraie), comme avec une durée <b>NaN</b>. 

Un texte vide ou manquant donne <b>NaN</b> : <b>d(2) = ''</b> remplace l'élément par <b>NaN</b>, et <b>d(2) = []</b> le supprime. Les textes <b>NaN</b>, <b>Inf</b> et <b>-Inf</b> sont acceptés. 

Un texte est converti par les comparaisons (<b>d == '00:00:02'</b>) et par <b>isequal</b>, <b>min</b>, <b>max</b>, <b>mod</b>, <b>rem</b>, <b>ismember</b> et les fonctions d'ensembles. Dans un tableau de textes, un texte invalide donne <b>NaN</b> quand au moins un autre texte est valide. Une valeur <b>double</b> est un nombre de jours. Le pas par défaut de <b>d1:d2</b> est d'un jour. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
d = duration(1, 2, 3)
seconds(d)
duration('1:02', 'InputFormat', 'mm:ss')
string(seconds([1 NaN]))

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
