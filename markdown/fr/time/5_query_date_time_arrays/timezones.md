# timezones

Liste les noms de fuseaux horaires disponibles dans la base embarquée.

## 📝 Syntaxe

- zones = timezones()
- [zones, version] = timezones()

## 📥 Argument d'entrée

- inputs - Aucun argument d entrée.

## 📤 Argument de sortie

- output - Un tableau string de noms de zones et, optionnellement, une chaîne de version des données.

## 📄 Description


Liste les noms de fuseaux horaires disponibles dans la base embarquée. 

La liste inclut les zones fournies par la petite base timezone embarquée et la pseudo-zone local. 

Array-valued inputs keep their data shape when the operation supports arrays. Scalar operands are expanded where the implementation defines scalar expansion.

## 💡 Exemple

Utilisation de base.

```matlab
[zones, version] = timezones()
any(strcmp(cellstr(zones), 'Europe/Paris'))

```


## 🔗 Voir aussi

[datetime](../../time/1_create_date_time_arrays/datetime.md), [duration](../../time/2_duration_calendar_duration/duration.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
