#import "../nelson_help.typ": *

= timezoneslist <time:5_query_date_time_arrays.timezoneslist>

List the time zone names of a time zone database.

== Syntax

- #raw("zones = timezoneslist()");
- #raw("zones = timezoneslist(dataPath)");
- #raw("[zones, version] = timezoneslist(dataPath)");

== Input argument

/ dataPath: a string: folder of the time zone database to use. An empty value keeps the current setting.

== Output argument

/ zones: a column string array: sorted zone and alias names, 'local' included.
/ version: a string: version of the database.

== Description

#strong[timezoneslist]; returns the names of the time zones known to the time zone functions. It is the low-level function behind #strong[timezones];, which passes the database shipped with Nelson.

 When a database is set, the list holds its zones and aliases with the 'local' pseudo-zone, and #strong[version]; is the database version. Without a database, the list holds 'local' and a short list of common zones, and #strong[version]; is 'date-3.0.5-posix'.

 When #strong[dataPath]; is given, it becomes the database folder of all the time zone functions for the rest of the session.


== Example

``````matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
[zones, version] = timezoneslist(dataPath);
version
zones(1:5)
``````


== See also

#nlink(<time:5_query_date_time_arrays.timezones>)[timezones];, #nlink(<time:5_query_date_time_arrays.timezonename>)[timezonename];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
