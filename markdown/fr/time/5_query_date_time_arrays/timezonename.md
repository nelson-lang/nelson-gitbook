# timezonename

Forme canonique d'un nom de fuseau horaire.

## 📝 Syntaxe

- name = timezonename(tz)
- name = timezonename(tz, dataPath)

## 📥 Argument d'entrée

- tz - une chaîne : nom de fuseau horaire, 'local', 'UTC', 'GMT', 'Z' ou un décalage comme '+2', 'UTC+0530' ou '-03:00'.
- dataPath - une chaîne : dossier de la base de fuseaux horaires à utiliser. Une valeur vide conserve le réglage courant.

## 📤 Argument de sortie

- name - un vecteur de caractères : le nom canonique du fuseau horaire.

## 📄 Description


<b>timezonename</b> vérifie un nom de fuseau horaire et retourne la forme stockée dans la propriété <b>TimeZone</b> d'un datetime. C'est une fonction de bas niveau utilisée par <b>datetime</b>. 

Les règles sont les suivantes : 

- 'UTC' et 'GMT' (sans tenir compte de la casse) donnent 'UTC' ; 'Z' donne '+00:00'. 
- un décalage écrit '+H', '+HH', '+HHMM' ou '+HH:MM', avec un préfixe 'UTC' ou 'GMT' facultatif, donne '+HH:MM' (de même pour '-'). 
- 'local' donne le nom du fuseau horaire du système d'exploitation lorsqu'une base est définie, 'local' sinon. 
- un nom de la base est retourné tel quel ; les fuseaux à décalage fixe de la famille 'Etc/' s'écrivent '+HH:MM' (par exemple 'Etc/GMT+5' donne '-05:00'). 
- un nom vide est retourné vide. 

Sans base, seule une courte liste de fuseaux courants est connue. Un nom inconnu provoque l'erreur <b>Nelson:datetime:UnknownTimeZone</b>. 

Lorsque <b>dataPath</b> est fourni, il devient le dossier de la base de toutes les fonctions de fuseau horaire pour le reste de la session.

## 💡 Exemple



```matlab
dataPath = [modulepath('time'), '/resources/tzdata'];
timezonename('gmt')
timezonename('UTC+2')
timezonename('Europe/Paris', dataPath)
timezonename('Etc/GMT+5', dataPath)
```


## 🔗 Voir aussi

[datetime](../../time/1_create_date_time_arrays/datetime.md), [timezones](../../time/5_query_date_time_arrays/timezones.md), [timezoneoffset](../../time/5_query_date_time_arrays/timezoneoffset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
