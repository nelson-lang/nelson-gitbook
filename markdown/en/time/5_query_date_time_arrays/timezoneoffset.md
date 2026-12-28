# timezoneoffset

Offset from UTC, in seconds, of a time zone at given serial date numbers.

## 📝 Syntax

- offset = timezoneoffset(dn, tz)
- offset = timezoneoffset(dn, tz, dataPath)
- offset = timezoneoffset(dn, tz, dataPath, reference)
- [offset, repeated] = timezoneoffset(dn, tz, dataPath, reference)

## 📥 Input argument

- dn - a numeric array: serial date numbers (see datenum).
- tz - a string: time zone name (for example 'Europe/Paris', 'UTC', 'local', '+05:30' or a POSIX TZ rule).
- dataPath - a string: folder of the time zone database to use. An empty value keeps the current setting.
- reference - a string: 'local' (default) when dn holds wall-clock times of tz, 'first' for the same with the first occurrence of an ambiguous time (end of daylight saving time), 'utc' when dn holds UTC instants.

## 📤 Output argument

- offset - a double array of the same size as dn: offset from UTC in seconds, daylight saving time included.
- repeated - a logical array of the same size as dn: with 'local' or 'first', true where the wall-clock time is ambiguous; with 'utc', true where the instant is the first of two instants with the same wall-clock time.

## 📄 Description


<b>timezoneoffset</b> returns, for each serial date number of <b>dn</b>, the offset in seconds between the time zone <b>tz</b> and UTC at that date. The offset includes daylight saving time when it applies. 

It is a low-level function used by <b>datetime</b>, <b>tzoffset</b> and the time zone conversions. Most scripts should use <b>tzoffset</b> on a datetime instead. 

The names 'UTC', 'GMT' and 'Z' (any case) mean UTC, 'local' means the time zone of the operating system, and a fixed offset can be given as '+HH:MM' or '-HH:MM'. Other names are searched in the time zone database. When no database is set, a short list of common zones and POSIX TZ rules such as 'EST5EDT,M3.2.0/2,M11.1.0/2' are still accepted. 

When <b>dataPath</b> is given, it becomes the database folder of all the time zone functions for the rest of the session. Nelson ships a database in <b>[modulepath('time'), '/resources/tzdata']</b>. 

When daylight saving time ends, a wall-clock time happens twice. With 'local' it is read as the later occurrence (standard time), with 'first' as the earlier one. A wall-clock time skipped when daylight saving time starts takes the offset before the change. 

Non-finite values of <b>dn</b> (NaN, Inf) give an offset of 0. An unknown time zone raises an error.

## 💡 Example

Offsets of Paris in winter and in summer.

```matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
dn = datenum(2024, [1 7], 15, 12, 0, 0);
offset = timezoneoffset(dn, 'Europe/Paris', dataPath)
offset_utc = timezoneoffset(dn, 'Europe/Paris', dataPath, 'utc')
timezoneoffset(dn, '+05:30')
```


## 🔗 See also

[tzoffset](../../time/5_query_date_time_arrays/tzoffset.md), [timezonedst](../../time/5_query_date_time_arrays/timezonedst.md), [timezonename](../../time/5_query_date_time_arrays/timezonename.md), [timezones](../../time/5_query_date_time_arrays/timezones.md), [datenum](../../time/1_create_date_time_arrays/datenum.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
