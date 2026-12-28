# isglobal

Vérifie si une variable est globale.

## 📝 Syntaxe

- state = isglobal(variable\_name)

## 📥 Argument d'entrée

- variable\_name - une chaîne : nom de la variable.

## 📤 Argument de sortie

- state - un booléen : vrai si la variable est globale.

## 📄 Description


<b>isglobal</b> renvoie vrai si <b>variable\_name</b> a été déclarée comme variable globale dans l'espace de travail courant, et faux sinon.

## 💡 Exemple



```matlab
y = 3;
isglobal y
global b
b = 3
isglobal b
clear global b
isglobal b
```


## 🔗 Voir aussi

[clear](../memory_manager/clear.md), [who](../memory_manager/who.md), [global](../memory_manager/global.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
