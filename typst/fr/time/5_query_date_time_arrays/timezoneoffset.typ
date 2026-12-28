#import "../nelson_help.typ": *

= timezoneoffset <time:5_query_date_time_arrays.timezoneoffset>

Décalage par rapport à UTC, en secondes, d'un fuseau horaire à des dates numériques données.

== Syntaxe

- #raw("offset = timezoneoffset(dn, tz)");
- #raw("offset = timezoneoffset(dn, tz, dataPath)");
- #raw("offset = timezoneoffset(dn, tz, dataPath, reference)");
- #raw("[offset, repeated] = timezoneoffset(dn, tz, dataPath, reference)");

== Argument d'entrée

/ dn: un tableau numérique : dates numériques (voir datenum).
/ tz: une chaîne : nom du fuseau horaire (par exemple 'Europe\/Paris', 'UTC', 'local', '+05:30' ou une règle TZ POSIX).
/ dataPath: une chaîne : dossier de la base de fuseaux horaires à utiliser. Une valeur vide conserve le réglage courant.
/ reference: une chaîne : 'local' (par défaut) lorsque dn contient des heures locales de tz, 'first' pour la même chose avec la première occurrence d'une heure ambiguë (fin de l'heure d'été), 'utc' lorsque dn contient des instants UTC.

== Argument de sortie

/ offset: un tableau de doubles de même taille que dn : décalage par rapport à UTC en secondes, heure d'été comprise.
/ repeated: un tableau logique de même taille que dn : avec 'local' ou 'first', vrai là où l'heure locale est ambiguë ; avec 'utc', vrai là où l'instant est le premier de deux instants ayant la même heure locale.

== Description

#strong[timezoneoffset]; retourne, pour chaque date numérique de #strong[dn];, le décalage en secondes entre le fuseau horaire #strong[tz]; et UTC à cette date. Le décalage inclut l'heure d'été lorsqu'elle s'applique.

 C'est une fonction de bas niveau utilisée par #strong[datetime];, #strong[tzoffset]; et les conversions de fuseau horaire. Dans la plupart des scripts, il vaut mieux appeler #strong[tzoffset]; sur un datetime.

 Les noms 'UTC', 'GMT' et 'Z' (sans tenir compte de la casse) désignent UTC, 'local' désigne le fuseau horaire du système d'exploitation, et un décalage fixe s'écrit '+HH:MM' ou '-HH:MM'. Les autres noms sont recherchés dans la base de fuseaux horaires. Sans base définie, une courte liste de fuseaux courants ainsi que les règles TZ POSIX comme 'EST5EDT,M3.2.0\/2,M11.1.0\/2' restent acceptées.

 Lorsque #strong[dataPath]; est fourni, il devient le dossier de la base de toutes les fonctions de fuseau horaire pour le reste de la session. Nelson fournit une base dans #strong[\[modulepath('time'), '\/resources\/tzdata'\]];.

 À la fin de l'heure d'été, une heure locale se produit deux fois. Avec 'local' elle est lue comme la seconde occurrence (heure standard), avec 'first' comme la première. Une heure locale sautée au passage à l'heure d'été prend le décalage d'avant le changement.

 Les valeurs non finies de #strong[dn]; (NaN, Inf) donnent un décalage de 0. Un fuseau horaire inconnu provoque une erreur.


== Exemple

Décalages de Paris en hiver et en été.

``````matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
dn = datenum(2024, [1 7], 15, 12, 0, 0);
offset = timezoneoffset(dn, 'Europe/Paris', dataPath)
offset_utc = timezoneoffset(dn, 'Europe/Paris', dataPath, 'utc')
timezoneoffset(dn, '+05:30')
``````


== Voir aussi

#nlink(<time:5_query_date_time_arrays.tzoffset>)[tzoffset];, #nlink(<time:5_query_date_time_arrays.timezonedst>)[timezonedst];, #nlink(<time:5_query_date_time_arrays.timezonename>)[timezonename];, #nlink(<time:5_query_date_time_arrays.timezones>)[timezones];, #nlink(<time:1_create_date_time_arrays.datenum>)[datenum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
