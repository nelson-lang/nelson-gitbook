# timezonedst

Indique si l'heure d'été est en vigueur dans un fuseau horaire à des dates numériques données.

## 📝 Syntaxe

- tf = timezonedst(dn, tz)
- [tf, shift] = timezonedst(dn, tz)
- tf = timezonedst(dn, tz, dataPath)
- [tf, shift] = timezonedst(dn, tz, dataPath)
- [tf, shift] = timezonedst(dn, tz, dataPath, reference)

## 📥 Argument d'entrée

- dn - un tableau numérique : dates numériques (voir datenum), lues comme des heures locales de tz.
- tz - une chaîne : nom du fuseau horaire (par exemple 'Europe/Paris', 'UTC', 'local', '+05:30' ou une règle TZ POSIX).
- dataPath - une chaîne : dossier de la base de fuseaux horaires à utiliser. Une valeur vide conserve le réglage courant.
- reference - une chaîne : 'local' (par défaut) ou 'first', l'occurrence lue pour une heure locale ambiguë (fin de l'heure d'été).

## 📤 Argument de sortie

- tf - un tableau logique de même taille que dn : vrai là où l'heure d'été s'applique.
- shift - un tableau double de même taille que dn : décalage d'heure d'été en secondes inclus dans le décalage UTC (0 en heure standard).

## 📄 Description


<b>timezonedst</b> retourne vrai pour chaque date numérique de <b>dn</b> à laquelle le fuseau horaire <b>tz</b> applique l'heure d'été. 

C'est une fonction de bas niveau utilisée par <b>isdst</b>. Dans la plupart des scripts, il vaut mieux appeler <b>isdst</b> sur un datetime. 

Les noms de fuseaux horaires sont interprétés comme dans <b>timezoneoffset</b>. UTC et les décalages fixes comme '+05:30' n'ont jamais d'heure d'été. Les valeurs non finies de <b>dn</b> donnent faux. 

Lorsque <b>dataPath</b> est fourni, il devient le dossier de la base de toutes les fonctions de fuseau horaire pour le reste de la session. Un fuseau horaire inconnu provoque une erreur. 

La seconde sortie <b>shift</b> donne le décalage réel, par exemple 1800 pour une règle de 30 minutes. Les valeurs non finies de <b>dn</b> donnent 0.

## 💡 Exemple

Heure d'été à New York en hiver et en été.

```matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
dn = datenum(2024, [1 7], 15, 12, 0, 0);
tf = timezonedst(dn, 'America/New_York', dataPath)
timezonedst(dn, 'UTC')
```


## 🔗 Voir aussi

[isdst](../../time/5_query_date_time_arrays/isdst.md), [timezoneoffset](../../time/5_query_date_time_arrays/timezoneoffset.md), [timezonename](../../time/5_query_date_time_arrays/timezonename.md), [datenum](../../time/1_create_date_time_arrays/datenum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
