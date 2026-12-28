#import "../nelson_help.typ": *

= timezoneslist <time:5_query_date_time_arrays.timezoneslist>

Liste les noms de fuseaux horaires d'une base de fuseaux horaires.

== Syntaxe

- #raw("zones = timezoneslist()");
- #raw("zones = timezoneslist(dataPath)");
- #raw("[zones, version] = timezoneslist(dataPath)");

== Argument d'entrée

/ dataPath: une chaîne : dossier de la base de fuseaux horaires à utiliser. Une valeur vide conserve le réglage courant.

== Argument de sortie

/ zones: un tableau string colonne : noms de fuseaux et d'alias triés, 'local' compris.
/ version: une chaîne : version de la base.

== Description

#strong[timezoneslist]; retourne les noms des fuseaux horaires connus des fonctions de fuseau horaire. C'est la fonction de bas niveau utilisée par #strong[timezones];, qui lui passe la base fournie avec Nelson.

 Lorsqu'une base est définie, la liste contient ses fuseaux et alias ainsi que la pseudo-zone 'local', et #strong[version]; est la version de la base. Sans base, la liste contient 'local' et une courte liste de fuseaux courants, et #strong[version]; vaut 'date-3.0.5-posix'.

 Lorsque #strong[dataPath]; est fourni, il devient le dossier de la base de toutes les fonctions de fuseau horaire pour le reste de la session.


== Exemple

``````matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
[zones, version] = timezoneslist(dataPath);
version
zones(1:5)
``````


== Voir aussi

#nlink(<time:5_query_date_time_arrays.timezones>)[timezones];, #nlink(<time:5_query_date_time_arrays.timezonename>)[timezonename];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
