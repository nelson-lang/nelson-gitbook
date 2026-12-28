# lasterr

Retourne ou définit le dernier message d'erreur.

## 📝 Syntaxe

- msg = lasterr()
- [msg, id] = lasterr()
- previous = lasterr(msg)
- previous = lasterr(msg, id)

## 📥 Argument d'entrée

- msg - message d'erreur : chaîne de caractères.
- id - identifiant d'erreur : chaîne de caractères.

## 📤 Argument de sortie

- msg - dernier message d'erreur : chaîne de caractères.
- id - dernier identifiant d'erreur : chaîne de caractères.

## 📄 Description


<b>msg = lasterr()</b> retourne le message de la dernière erreur enregistrée. 

<b>[msg, id] = lasterr()</b> retourne aussi l'identifiant de l'erreur. 

<b>lasterr(msg)</b> et <b>lasterr(msg, id)</b> définissent le dernier message d'erreur (et l'identifiant), et retournent le message précédent.

## 💡 Exemple



```matlab
try
  error('MyPkg:boom', 'exploded');
catch
end
[msg, id] = lasterr()
```


## 🔗 Voir aussi

[lasterror](../error_manager/lasterror.md), [error](../error_manager/error.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
