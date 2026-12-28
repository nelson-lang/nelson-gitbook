# MException.last

Renvoie ou efface la dernière MException non interceptée.

## 📝 Syntaxe

- exception = MException.last
- MException.last('reset')

## 📤 Argument de sortie

- exception - un objet MException.

## 📄 Description


<b>MException.last</b> renvoie la dernière exception non interceptée enregistrée par l'évaluateur. Les exceptions traitées par un bloc catch ne la modifient pas. 

<b>MException.last('reset')</b> efface l'exception enregistrée.

## 💡 Exemple



```matlab
MException.last('reset');
exception = MException.last
```


## 🔗 Voir aussi

[MException](../error_manager/MException.md), [lasterror](../error_manager/lasterror.md), [getLastReport](../error_manager/getLastReport.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
