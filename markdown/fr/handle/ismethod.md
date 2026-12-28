# ismethod

Renvoie true si une méthode publique appartient a un objet ou une classe.

## 📝 Syntaxe

- res = ismethod(h, methodname)
- res = ismethod(obj, methodname)
- res = ismethod(className, methodname)

## 📥 Argument d'entrée

- h - un objet handle
- obj - un objet classdef
- className - un nom de classe sous forme de chaîne
- methodname - une chaîne

## 📤 Argument de sortie

- res - un logique: true ou false

## 📄 Description


<b>ismethod</b> renvoie un logique 1 si la méthode est publique pour l'objet ou la classe, et 0 sinon. 

Pour les classes classdef, les méthodes privées et protégées ne sont pas exposées comme méthodes publiques.

## 💡 Exemple

Tester l'existence d'une méthode publique.

```matlab
d = [tempdir(), 'nelson_help_ismethod/'];
mkdir(d);
filewrite([d, '/NelsonHelpIsMethodPoint.m'], ["classdef NelsonHelpIsMethodPoint"; "  methods"; "    function r = value(obj)"; "      r = 1;"; "    end"; "  end"; "end"]);
addpath(d);
tf = ismethod('NelsonHelpIsMethodPoint', 'value')
```


## 🔗 Voir aussi

[isprop](../handle/isprop.md), [methods](../handle/methods.md), [classdef](../interpreter/classdef.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | support des noms de classe classdef ajouté |

<!--
## 👤 Auteur

Allan CORNET
-->
