# timezoneslist

Liste les noms de fuseaux horaires d'une base de fuseaux horaires.

## 📝 Syntaxe

- zones = timezoneslist()
- zones = timezoneslist(dataPath)
- [zones, version] = timezoneslist(dataPath)

## 📥 Argument d'entrée

- dataPath - une chaîne : dossier de la base de fuseaux horaires à utiliser. Une valeur vide conserve le réglage courant.

## 📤 Argument de sortie

- zones - un tableau string colonne : noms de fuseaux et d'alias triés, 'local' compris.
- version - une chaîne : version de la base.

## 📄 Description


<b>timezoneslist</b> retourne les noms des fuseaux horaires connus des fonctions de fuseau horaire. C'est la fonction de bas niveau utilisée par <b>timezones</b>, qui lui passe la base fournie avec Nelson. 

Lorsqu'une base est définie, la liste contient ses fuseaux et alias ainsi que la pseudo-zone 'local', et <b>version</b> est la version de la base. Sans base, la liste contient 'local' et une courte liste de fuseaux courants, et <b>version</b> vaut 'date-3.0.5-posix'. 

Lorsque <b>dataPath</b> est fourni, il devient le dossier de la base de toutes les fonctions de fuseau horaire pour le reste de la session.

## 💡 Exemple



```matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
[zones, version] = timezoneslist(dataPath);
version
zones(1:5)
```


## 🔗 Voir aussi

[timezones](../../time/5_query_date_time_arrays/timezones.md), [timezonename](../../time/5_query_date_time_arrays/timezonename.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
