# mexCallMATLAB

Appelle une fonction NELSON

## 📝 Syntaxe

- #include "mex.h"
- int mexCallMATLAB(int nlhs, mxArray \*plhs[], int nrhs, mxArray \*prhs[], const char \*command\_name);

## 📥 Argument d'entrée

- nlhs - nombre d'arguments de sortie souhaités.
- plhs - pointeur vers un tableau de mxArray (sortie).
- nrhs - nombre d'arguments d'entrée souhaités.
- prhs - pointeur vers un tableau de mxArray (entrée).
- command\_name - chaîne de caractères contenant le nom de la fonction NELSON appelée.

## 📤 Argument de sortie

- valeur retournée - 0 si l'appel réussit, et une valeur non nulle en cas d'échec.

## 📄 Description


<b>mexCallMATLAB</b> appelle une fonction NELSON. 

Par défaut, une erreur dans la fonction appelée arrête la fonction MEX et rend le contrôle à Nelson. 

Après <b>mexSetTrapFlag(1)</b>, mexCallMATLAB renvoie une valeur non nulle à la place. Ce réglage dure jusqu'à la fin de l'appel de la fonction MEX.

## 💡 Exemple



```matlab
edit([modulepath('mex', 'tests'), '/test_mexCallMATLAB.m'])
```


## 🔗 Voir aussi

[eval](../core/eval.md), [mexCallMATLABWithTrap](../mex/mexCallMATLABWithTrap.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
