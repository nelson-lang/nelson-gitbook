#import "../nelson_help.typ": *

= timezonedst <time:5_query_date_time_arrays.timezonedst>

Tells if daylight saving time is in effect in a time zone at given serial date numbers.

== Syntax

- #raw("tf = timezonedst(dn, tz)");
- #raw("[tf, shift] = timezonedst(dn, tz)");
- #raw("tf = timezonedst(dn, tz, dataPath)");
- #raw("[tf, shift] = timezonedst(dn, tz, dataPath)");
- #raw("[tf, shift] = timezonedst(dn, tz, dataPath, reference)");

== Input argument

/ dn: a numeric array: serial date numbers (see datenum), read as wall-clock times of tz.
/ tz: a string: time zone name (for example 'Europe\/Paris', 'UTC', 'local', '+05:30' or a POSIX TZ rule).
/ dataPath: a string: folder of the time zone database to use. An empty value keeps the current setting.
/ reference: a string: 'local' (default) or 'first', the occurrence read for an ambiguous wall-clock time (end of daylight saving time).

== Output argument

/ tf: a logical array of the same size as dn: true where daylight saving time applies.
/ shift: a double array of the same size as dn: daylight saving shift in seconds included in the UTC offset (0 in standard time).

== Description

#strong[timezonedst]; returns true for each serial date number of #strong[dn]; at which the time zone #strong[tz]; observes daylight saving time.

 It is a low-level function used by #strong[isdst];. Most scripts should call #strong[isdst]; on a datetime instead.

 Time zone names are read as in #strong[timezoneoffset];. UTC and fixed offsets such as '+05:30' never observe daylight saving time. Non-finite values of #strong[dn]; give false.

 When #strong[dataPath]; is given, it becomes the database folder of all the time zone functions for the rest of the session. An unknown time zone raises an error.

 The second output #strong[shift]; gives the real shift, for example 1800 for a 30 minute rule. Non-finite values of #strong[dn]; give 0.


== Example

Daylight saving time in New York in winter and in summer.

``````matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
dn = datenum(2024, [1 7], 15, 12, 0, 0);
tf = timezonedst(dn, 'America/New_York', dataPath)
timezonedst(dn, 'UTC')
``````


== See also

#nlink(<time:5_query_date_time_arrays.isdst>)[isdst];, #nlink(<time:5_query_date_time_arrays.timezoneoffset>)[timezoneoffset];, #nlink(<time:5_query_date_time_arrays.timezonename>)[timezonename];, #nlink(<time:1_create_date_time_arrays.datenum>)[datenum];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
