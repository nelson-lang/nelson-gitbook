# timezoneoffset

Décalage par rapport à UTC, en secondes, d'un fuseau horaire à des dates numériques données.

## 📝 Syntaxe

- offset = timezoneoffset(dn, tz)
- offset = timezoneoffset(dn, tz, dataPath)
- offset = timezoneoffset(dn, tz, dataPath, reference)
- [offset, repeated] = timezoneoffset(dn, tz, dataPath, reference)

## 📥 Argument d'entrée

- dn - un tableau numérique : dates numériques (voir datenum).
- tz - une chaîne : nom du fuseau horaire (par exemple 'Europe/Paris', 'UTC', 'local', '+05:30' ou une règle TZ POSIX).
- dataPath - une chaîne : dossier de la base de fuseaux horaires à utiliser. Une valeur vide conserve le réglage courant.
- reference - une chaîne : 'local' (par défaut) lorsque dn contient des heures locales de tz, 'first' pour la même chose avec la première occurrence d'une heure ambiguë (fin de l'heure d'été), 'utc' lorsque dn contient des instants UTC.

## 📤 Argument de sortie

- offset - un tableau de doubles de même taille que dn : décalage par rapport à UTC en secondes, heure d'été comprise.
- repeated - un tableau logique de même taille que dn : avec 'local' ou 'first', vrai là où l'heure locale est ambiguë ; avec 'utc', vrai là où l'instant est le premier de deux instants ayant la même heure locale.

## 📄 Description


<b>timezoneoffset</b> retourne, pour chaque date numérique de <b>dn</b>, le décalage en secondes entre le fuseau horaire <b>tz</b> et UTC à cette date. Le décalage inclut l'heure d'été lorsqu'elle s'applique. 

C'est une fonction de bas niveau utilisée par <b>datetime</b>, <b>tzoffset</b> et les conversions de fuseau horaire. Dans la plupart des scripts, il vaut mieux appeler <b>tzoffset</b> sur un datetime. 

Les noms 'UTC', 'GMT' et 'Z' (sans tenir compte de la casse) désignent UTC, 'local' désigne le fuseau horaire du système d'exploitation, et un décalage fixe s'écrit '+HH:MM' ou '-HH:MM'. Les autres noms sont recherchés dans la base de fuseaux horaires. Sans base définie, une courte liste de fuseaux courants ainsi que les règles TZ POSIX comme 'EST5EDT,M3.2.0/2,M11.1.0/2' restent acceptées. 

Lorsque <b>dataPath</b> est fourni, il devient le dossier de la base de toutes les fonctions de fuseau horaire pour le reste de la session. Nelson fournit une base dans <b>[modulepath('time'), '/resources/tzdata']</b>. 

À la fin de l'heure d'été, une heure locale se produit deux fois. Avec 'local' elle est lue comme la seconde occurrence (heure standard), avec 'first' comme la première. Une heure locale sautée au passage à l'heure d'été prend le décalage d'avant le changement. 

Les valeurs non finies de <b>dn</b> (NaN, Inf) donnent un décalage de 0. Un fuseau horaire inconnu provoque une erreur.

## 💡 Exemple

Décalages de Paris en hiver et en été.

```matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
dn = datenum(2024, [1 7], 15, 12, 0, 0);
offset = timezoneoffset(dn, 'Europe/Paris', dataPath)
offset_utc = timezoneoffset(dn, 'Europe/Paris', dataPath, 'utc')
timezoneoffset(dn, '+05:30')
```


## 🔗 Voir aussi

[tzoffset](../../time/5_query_date_time_arrays/tzoffset.md), [timezonedst](../../time/5_query_date_time_arrays/timezonedst.md), [timezonename](../../time/5_query_date_time_arrays/timezonename.md), [timezones](../../time/5_query_date_time_arrays/timezones.md), [datenum](../../time/1_create_date_time_arrays/datenum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
