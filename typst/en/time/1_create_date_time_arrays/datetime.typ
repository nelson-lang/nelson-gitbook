#import "../nelson_help.typ": *

= datetime <time:1_create_date_time_arrays.datetime>

Create datetime arrays from calendar parts, text, or numeric date representations.

== Syntax

- #raw("t = datetime()");
- #raw("t = datetime(y, m, d)");
- #raw("t = datetime(y, m, d, h, mi, s)");
- #raw("t = datetime(text, 'InputFormat', fmt)");
- #raw("t = datetime(x, 'ConvertFrom', kind)");

== Input argument

/ inputs: Year, month, day, optional time parts, text input, numeric input, and name-value options such as Format, TimeZone, InputFormat, PivotYear, ConvertFrom, Epoch, and TicksPerSecond.

== Output argument

/ output: A datetime array storing serial date values plus display format and timezone metadata.

== Description

Create datetime arrays from calendar parts, text, or numeric date representations.

 Use datetime to construct temporal values used by the other date and time functions. Numeric matrices with three or six columns are interpreted as date vectors; scalar and array components are expanded to a common size.

 #strong[string]; returns the formatted text of each element and #strong[\<missing\>]; for #strong[NaT];; the display, #strong[char]; and #strong[cellstr]; keep the text NaT (#strong[cellstr(d, fmt)]; uses the format #strong[fmt];). #strong[datetime(missing)];, and assigning #strong[missing]; into a datetime array, give #strong[NaT];.

 #strong[datetime.empty(m, n, ...)]; returns an empty datetime array; growing an array by assignment fills the new elements with #strong[NaT];. A comparison with #strong[missing]; is false (#strong[\~\=]; is true), as with #strong[NaT];.

 #strong[TimeZone]; names a time zone (for example #strong['Europe\/Paris'];, #strong['UTC'];, a fixed offset #strong['+05:30'];, a duration offset, or #strong['local']; for the system time zone). Setting it on a datetime that has a time zone keeps the same instants and moves the wall clock; on a datetime without one it keeps the wall clock. #strong[posixtime]; and #strong[juliandate]; inputs are UTC instants. Datetimes of different time zones compare, subtract and concatenate by instant (in the time zone of the first operand); a datetime with a time zone never combines with one without. A wall-clock time skipped by a daylight saving change moves after the gap, an ambiguous one is standard time, and fixed-length durations count elapsed time.

 Without #strong[InputFormat];, the layout of the first date text is detected among 'yyyy-MM-dd HH:mm:ss.S', 'yyyy-MM-dd HH:mm:ss', 'yyyy-MM-dd HH:mm', 'yyyy-MM-dd hh:mm a', 'yyyy-MM-dd''T''HH:mm:ss', 'yyyy-MM-dd', 'dd-MMM-yyyy HH:mm:ss', 'dd-MMM-yyyy HH:mm', 'dd-MMM-yyyy', 'MM\/dd\/yyyy HH:mm:ss', 'MM\/dd\/yyyy', 'dd\/MM\/yyyy' (when the day is above 12) and 'MMM d, yyyy' (one-digit fields allowed), and used for every text: a text of another layout, or with an invalid month, day or time, is #strong[NaT];. A given #strong[Format]; is tried first. When the first date text has no known layout, an error is raised (empty text, #strong[NaT]; and words such as #strong[now]; are not date texts). With #strong[InputFormat];, texts that do not follow it are #strong[NaT];, and an error is raised only when none of them does. A guessed 'MM\/dd\/yyyy' layout gives a warning (#strong[Nelson:datetime:AmbiguousDateString];) when no day is above 12, since 'dd\/MM\/yyyy' could also apply.

 A year read with 'yyyy', 'uuuu' or a guessed layout is the year as written ('24' is the year 24). With 'y' or 'yy', a two-digit year falls in the 100 years that start at #strong[PivotYear]; (default: the current year minus 50). In numeric fields written without separators (for example 'yyyyMMdd'), each field but the first takes its full width and the first one takes the remaining digits ('240102' is 2-Jan-2024), and spaces of #strong[InputFormat]; match any spaces of the text. Date fields that the format does not give come from today (in #strong[TimeZone];) above its largest date field and are 1 below it: 'HH:mm' gives today, 'dd' the current month, 'MM' the first day of the month; missing time fields are 0.

 Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.


== Example

Basic usage.

``````matlab
t = datetime(2024, 5, 17, 13, 14, 15)
[y, m, d] = ymd(t)
posixtime(datetime(1970, 1, 2))

``````


== See also

#nlink(<time:1_create_date_time_arrays.datetime>)[datetime];, #nlink(<time:2_duration_calendar_duration.duration>)[duration];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
