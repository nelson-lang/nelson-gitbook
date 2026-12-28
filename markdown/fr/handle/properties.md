# properties

Renvoie les noms des propriétés publiques d'un objet ou d'une classe.

## 📝 Syntaxe

- properties(h)
- c = properties(h)
- c = properties(obj)
- c = properties(className)

## 📥 Argument d'entrée

- h - un objet handle
- obj - un objet classdef
- className - un nom de classe sous forme de chaîne, y compris les noms qualifiés par paquet

## 📤 Argument de sortie

- c - un tableau (cell) de chaînes

## 📄 Description


<b>properties</b> renvoie un tableau de chaînes contenant les noms des propriétés publiques. 

Pour les classes classdef, les propriétés privées, protégées et limitées par liste d'accès ne sont pas listées. Les propriétés constantes peuvent être lues avec <b>ClassName.PropertyName</b>. 

Pour les tableaux d'objets classdef, <b>properties</b> renvoie les propriétés publiques de la classe des éléments. 

Les propriétés dépendantes et les événements automatiques de propriétés observables sont analysés comme attributs, mais le dispatch des méthodes get/set et les notifications automatiques restent limites.

## 💡 Exemple

Lister les propriétés publiques d'un tableau d'objets classdef.

```matlab
clear classes
d = [tempdir(), 'nelson_help_properties/'];
mkdir(d);
filewrite([d, '/NelsonHelpPropertiesPoint.m'], ["classdef NelsonHelpPropertiesPoint"; "  properties"; "    X = 0"; "  end"; "end"]);
addpath(d);
a = NelsonHelpPropertiesPoint();
b = NelsonHelpPropertiesPoint();
p = properties([a, b])
```


## 🔗 Voir aussi

[isprop](../handle/isprop.md), [classdef](../interpreter/classdef.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | support des noms de classe classdef ajouté |
| 2.0.0   | support des tableaux d'objets classdef ajouté |

<!--
## 👤 Auteur

Allan CORNET
-->
