# timezonedst

Tells if daylight saving time is in effect in a time zone at given serial date numbers.

## 📝 Syntax

- tf = timezonedst(dn, tz)
- [tf, shift] = timezonedst(dn, tz)
- tf = timezonedst(dn, tz, dataPath)
- [tf, shift] = timezonedst(dn, tz, dataPath)
- [tf, shift] = timezonedst(dn, tz, dataPath, reference)

## 📥 Input argument

- dn - a numeric array: serial date numbers (see datenum), read as wall-clock times of tz.
- tz - a string: time zone name (for example 'Europe/Paris', 'UTC', 'local', '+05:30' or a POSIX TZ rule).
- dataPath - a string: folder of the time zone database to use. An empty value keeps the current setting.
- reference - a string: 'local' (default) or 'first', the occurrence read for an ambiguous wall-clock time (end of daylight saving time).

## 📤 Output argument

- tf - a logical array of the same size as dn: true where daylight saving time applies.
- shift - a double array of the same size as dn: daylight saving shift in seconds included in the UTC offset (0 in standard time).

## 📄 Description


<b>timezonedst</b> returns true for each serial date number of <b>dn</b> at which the time zone <b>tz</b> observes daylight saving time. 

It is a low-level function used by <b>isdst</b>. Most scripts should call <b>isdst</b> on a datetime instead. 

Time zone names are read as in <b>timezoneoffset</b>. UTC and fixed offsets such as '+05:30' never observe daylight saving time. Non-finite values of <b>dn</b> give false. 

When <b>dataPath</b> is given, it becomes the database folder of all the time zone functions for the rest of the session. An unknown time zone raises an error. 

The second output <b>shift</b> gives the real shift, for example 1800 for a 30 minute rule. Non-finite values of <b>dn</b> give 0.

## 💡 Example

Daylight saving time in New York in winter and in summer.

```matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
dn = datenum(2024, [1 7], 15, 12, 0, 0);
tf = timezonedst(dn, 'America/New_York', dataPath)
timezonedst(dn, 'UTC')
```


## 🔗 See also

[isdst](../../time/5_query_date_time_arrays/isdst.md), [timezoneoffset](../../time/5_query_date_time_arrays/timezoneoffset.md), [timezonename](../../time/5_query_date_time_arrays/timezonename.md), [datenum](../../time/1_create_date_time_arrays/datenum.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
