# clearvars

Supprime des variables de l'espace de travail courant.

## 📝 Syntaxe

- clearvars
- clearvars variable\_name\_1 ... variable\_name\_N
- clearvars('-except', keep\_variable\_1, ..., keep\_variable\_N)
- clearvars(variable\_name\_1, ..., variable\_name\_N, '-except', keep\_variable\_1, ..., keep\_variable\_N)
- clearvars('-regexp', expression\_1, ..., expression\_N)
- clearvars(..., '-except', '-regexp', keep\_expression\_1, ..., keep\_expression\_N)
- clearvars('-global', ...)

## 📥 Argument d'entrée

- variable\_name - un vecteur de caractères ou un scalaire string : nom de variable ou motif avec le joker \*.
- keep\_variable - un vecteur de caractères ou un scalaire string : nom de variable ou motif avec le joker \* a conserver.
- -regexp - sélectionne les variables dont le nom correspond à l'une des expressions régulières.
- -except - conserve les variables correspondantes et supprime les autres variables sélectionnées.
- -global - supprime les variables globales correspondantes. Cette option doit être le premier argument.

## 📄 Description


<b>clearvars</b> supprime des variables de l'espace de travail courant. Sans argument, toutes les variables de l'espace de travail courant sont supprimées. 

Les variables nommées peuvent être passées sous forme commande ou sous forme fonction. Les options sont passées sous forme fonction. 

Les motifs avec joker utilisent <b>\*</b> pour correspondre à toute suite de caractères. Les expressions régulières sont activées avec <b>-regexp</b>. 

Quand une variable est globale, <b>clearvars</b> sans <b>-global</b> la retire seulement de l'espace de travail courant. Avec <b>-global</b>, les variables globales correspondantes sont supprimées de l'espace global.

## 💡 Exemples

Supprimer des variables nommées.

```matlab
a = 1;
b = 2;
c = 3;
clearvars a c
who
```
Supprimer toutes les variables sauf celles indiquées.

```matlab
A = 1;
B = 2;
C = 3;
clearvars('-except', 'A', 'C')
who
```
Supprimer des variables avec un joker et en conserver une.

```matlab
alpha = 1;
angle = 2;
beta = 3;
clearvars('a*', '-except', 'angle')
who
```
Supprimer des variables avec des expressions régulières.

```matlab
MonValue = 1;
TueValue = 2;
KeepValue = 3;
clearvars('-regexp', '^(Mon|Tue)')
who
```
Supprimer des variables globales sauf celles indiquées.

```matlab
global gx gy
gx = 1;
gy = 2;
clearvars('-global', '-except', 'gx')
isglobal('gx')
isglobal('gy')
clear global gx gy
```


## 🔗 Voir aussi

[clear](../memory_manager/clear.md), [who](../memory_manager/who.md), [isglobal](../memory_manager/isglobal.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
