#import "../nelson_help.typ": *

= timezonename <time:5_query_date_time_arrays.timezonename>

Canonical form of a time zone name.

== Syntax

- #raw("name = timezonename(tz)");
- #raw("name = timezonename(tz, dataPath)");

== Input argument

/ tz: a string: time zone name, 'local', 'UTC', 'GMT', 'Z' or an offset such as '+2', 'UTC+0530' or '-03:00'.
/ dataPath: a string: folder of the time zone database to use. An empty value keeps the current setting.

== Output argument

/ name: a character vector: the canonical time zone name.

== Description

#strong[timezonename]; checks a time zone name and returns the form stored in the #strong[TimeZone]; property of a datetime. It is a low-level function used by #strong[datetime];.

 The rules are:

 

- 'UTC' and 'GMT' (any case) give 'UTC'; 'Z' gives '+00:00'.
- an offset written '+H', '+HH', '+HHMM' or '+HH:MM', with an optional 'UTC' or 'GMT' prefix, gives '+HH:MM' (same for '-').
- 'local' gives the name of the operating system time zone when a database is set, 'local' otherwise.
- a database name is returned as is; fixed offset zones of the 'Etc\/' family are written as '+HH:MM' (for example 'Etc\/GMT+5' gives '-05:00').
- an empty name is returned empty. Without a database, only a short list of common zones is known. An unknown name raises the error #strong[Nelson:datetime:UnknownTimeZone];.

 When #strong[dataPath]; is given, it becomes the database folder of all the time zone functions for the rest of the session.


== Example

``````matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
timezonename('gmt')
timezonename('UTC+2')
timezonename('Europe/Paris', dataPath)
timezonename('Etc/GMT+5', dataPath)
``````


== See also

#nlink(<time:1_create_date_time_arrays.datetime>)[datetime];, #nlink(<time:5_query_date_time_arrays.timezones>)[timezones];, #nlink(<time:5_query_date_time_arrays.timezoneoffset>)[timezoneoffset];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
