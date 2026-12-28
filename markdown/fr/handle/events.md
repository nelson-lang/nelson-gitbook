# events

Renvoie les noms des événements d'un objet ou d'une classe classdef.

## 📝 Syntaxe

- c = events(obj)
- c = events(objArray)
- c = events(className)

## 📥 Argument d'entrée

- obj - un objet classdef ou handle
- objArray - un tableau d'objets classdef ou de handles
- className - un nom de classe sous forme de chaîne, y compris les noms qualifiés par paquet

## 📤 Argument de sortie

- c - un tableau (cell) de chaînes

## 📄 Description


<b>events</b> renvoie les noms des événements publics déclarés par une classe classdef. 

Les événements caches et les événements avec un accès d'écoute non public sont omis de la liste retournée. 

Pour les tableaux d'objets classdef, <b>events</b> renvoie les événements de la classe des éléments. 

Les classes handle exposent aussi l'événement <b>ObjectBeingDestroyed</b>.

## 💡 Exemple

Lister les événements déclarés par un tableau de handles classdef.

```matlab
clear classes
d = [tempdir(), 'nelson_help_events/'];
mkdir(d);
filewrite([d, '/NelsonHelpEventCounter.m'], ["classdef NelsonHelpEventCounter < handle"; "  events"; "    CountChanged"; "  end"; "  methods"; "    function trigger(obj)"; "      notify(obj, 'CountChanged');"; "    end"; "  end"; "end"]);
addpath(d);
a = NelsonHelpEventCounter();
b = NelsonHelpEventCounter();
e = events([a, b]);
delete([a, b])
```


## 🔗 Voir aussi

[addlistener](../handle/addlistener.md), [notify](../handle/notify.md), [classdef](../interpreter/classdef.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | support classdef ajouté |
| 2.0.0   | support des tableaux d'objets classdef documente |

<!--
## 👤 Auteur

Allan CORNET
-->
