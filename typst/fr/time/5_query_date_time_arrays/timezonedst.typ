#import "../nelson_help.typ": *

= timezonedst <time:5_query_date_time_arrays.timezonedst>

Indique si l'heure d'été est en vigueur dans un fuseau horaire à des dates numériques données.

== Syntaxe

- #raw("tf = timezonedst(dn, tz)");
- #raw("[tf, shift] = timezonedst(dn, tz)");
- #raw("tf = timezonedst(dn, tz, dataPath)");
- #raw("[tf, shift] = timezonedst(dn, tz, dataPath)");
- #raw("[tf, shift] = timezonedst(dn, tz, dataPath, reference)");

== Argument d'entrée

/ dn: un tableau numérique : dates numériques (voir datenum), lues comme des heures locales de tz.
/ tz: une chaîne : nom du fuseau horaire (par exemple 'Europe\/Paris', 'UTC', 'local', '+05:30' ou une règle TZ POSIX).
/ dataPath: une chaîne : dossier de la base de fuseaux horaires à utiliser. Une valeur vide conserve le réglage courant.
/ reference: une chaîne : 'local' (par défaut) ou 'first', l'occurrence lue pour une heure locale ambiguë (fin de l'heure d'été).

== Argument de sortie

/ tf: un tableau logique de même taille que dn : vrai là où l'heure d'été s'applique.
/ shift: un tableau double de même taille que dn : décalage d'heure d'été en secondes inclus dans le décalage UTC (0 en heure standard).

== Description

#strong[timezonedst]; retourne vrai pour chaque date numérique de #strong[dn]; à laquelle le fuseau horaire #strong[tz]; applique l'heure d'été.

 C'est une fonction de bas niveau utilisée par #strong[isdst];. Dans la plupart des scripts, il vaut mieux appeler #strong[isdst]; sur un datetime.

 Les noms de fuseaux horaires sont interprétés comme dans #strong[timezoneoffset];. UTC et les décalages fixes comme '+05:30' n'ont jamais d'heure d'été. Les valeurs non finies de #strong[dn]; donnent faux.

 Lorsque #strong[dataPath]; est fourni, il devient le dossier de la base de toutes les fonctions de fuseau horaire pour le reste de la session. Un fuseau horaire inconnu provoque une erreur.

 La seconde sortie #strong[shift]; donne le décalage réel, par exemple 1800 pour une règle de 30 minutes. Les valeurs non finies de #strong[dn]; donnent 0.


== Exemple

Heure d'été à New York en hiver et en été.

``````matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
dn = datenum(2024, [1 7], 15, 12, 0, 0);
tf = timezonedst(dn, 'America/New_York', dataPath)
timezonedst(dn, 'UTC')
``````


== Voir aussi

#nlink(<time:5_query_date_time_arrays.isdst>)[isdst];, #nlink(<time:5_query_date_time_arrays.timezoneoffset>)[timezoneoffset];, #nlink(<time:5_query_date_time_arrays.timezonename>)[timezonename];, #nlink(<time:1_create_date_time_arrays.datenum>)[datenum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
