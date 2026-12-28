# license

Affiche les informations de licence.

## 📝 Syntaxe

- license
- r = license
- [r, txt] = license
- tf = license('test', feature)
- [tf, msg] = license('checkout', feature)

## 📤 Argument de sortie

- r - a string: minimal string description about license
- txt - a string: complète license text.
- tf - 1 si <b>feature</b> est Nelson ou un module chargé dans cette session, 0 sinon.

## 📄 Description


Affiche ou retourne les informations de licence associées à l'installation de Nelson. 

<b>license('test', feature)</b> indique si une fonctionnalité est disponible : <b>feature</b> vaut <b>'nelson'</b> ou le nom d'un module. <b>[tf, msg] = license('checkout', feature)</b> fait de même et renvoie aussi un message si elle est absente.

## 💡 Exemple



```matlab
license()
r = license()
[r,txt] = license()
```


## 🔗 Voir aussi

[banner](../core/banner.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
