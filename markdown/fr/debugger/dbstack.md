# dbstack

Pile d'appels (call stack).

## 📝 Syntaxe

- dbstack
- st = dbstack()
- dbstack(omit)
- [st, I] = dbstack(omit)
- dbstack('-completenames')
- st = dbstack('-completenames')
- dbstack('-completenames', omit)
- st = dbstack('-completenames', omit)

## 📥 Argument d'entrée

- omit - un entier : nombre de trames les plus internes omises (0 par défaut).

## 📤 Argument de sortie

- st - une structure
- I - un entier : indice dans st de la trame de l'espace de travail courant (1 sauf après dbup).

## 📄 Description


<b>dbstack</b> affiche les noms de fichiers et les numéros de ligne des appels de fonctions. 

<b>dbstack('-completenames')</b> affiche les chemins de fichiers complets. 

Une fonction locale est affichée sous la forme <b>file>local\_function</b>, celle que prennent <b>dbstop</b> et <b>which</b> ; le champ <b>name</b> de la sortie contient le nom de la fonction seul. 

La trame de l'espace de travail courant est marquée par <b>></b>. Les fonctions intégrées n'ont pas de trame.

## 💡 Exemple

Creates a myfun.m and calls it.

```matlab
function myfun(x)
dbstack();
end
```


## 🔗 Voir aussi

[which](../functions_manager/which.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | Fonctions locales affichées sous la forme file>local_function, une ligne par appel : In nom (line n) ; omit compte les trames affichées ; trame courante marquée ; sortie I. |

<!--
## 👤 Auteur

Allan CORNET
-->
