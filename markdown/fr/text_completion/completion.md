# completion

Calcule les candidats de complétion de texte.

## 📝 Syntaxe

- r = completion(line)

## 📥 Argument d'entrée

- line - une chaîne : préfixe de ligne de commande à compléter.

## 📤 Argument de sortie

- r - une structure avec le préfixe de complétion et les listes de candidats.

## 📄 Description


<b>completion</b> expose le moteur utilisé par la console, le terminal graphique et l'éditeur de texte. 

La structure retournée contient <b>prefix</b>, <b>showpopup</b>, <b>files</b>, <b>builtin</b>, <b>macros</b>, <b>variables</b>, <b>fields</b>, <b>properties</b> et <b>methods</b>. 

Les objets et noms de classes classdef sont complètes à partir de leurs propriétés et méthodes publiques, y compris les constantes de classe et méthodes statiques.

## 💡 Exemple

Compléter un objet classdef.

```matlab
clear classes
d = [tempdir(), 'nelson_help_completion_classdef_fr/'];
mkdir(d);
filewrite([d, '/NelsonHelpCompletionPointFr.m'], ["classdef NelsonHelpCompletionPointFr"; "  properties"; "    X = 0"; "  end"; "  properties (Constant)"; "    Dimension = 2"; "  end"; "  methods"; "    function r = value(obj)"; "      r = obj.X;"; "    end"; "  end"; "  methods (Static)"; "    function obj = origin()"; "      obj = NelsonHelpCompletionPointFr();"; "    end"; "  end"; "end"]);
addpath(d);
p = NelsonHelpCompletionPointFr();
objectCompletion = completion('p.')
classCompletion = completion('NelsonHelpCompletionPointFr.')
```


## 🔗 Voir aussi

[methods](../handle/methods.md), [properties](../handle/properties.md), [classdef](../interpreter/classdef.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | moteur de complétion exposé pour les tests et scripts |

<!--
## 👤 Auteur

Allan CORNET
-->
