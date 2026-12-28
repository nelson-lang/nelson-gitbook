# asserts.noError

Vérifie qu'une commande se termine sans erreur.

## 📝 Syntaxe

- asserts.noError(command)
- [res, msg] = asserts.noError(command)

## 📥 Argument d'entrée

- command - Commande texte évaluée dans le contexte courant.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque l'évaluation de la commande ne lève pas d'erreur. 

Avec sorties, les erreurs inattendues sont retournées comme échecs d'assertion au lieu d'être levées directement.

## 💡 Exemples

Command without error

```matlab
asserts.noError('1 + 1');
```
Capture an unexpected error

```matlab
[res, msg] = asserts.noError('cos');
```


## 🔗 Voir aussi

[asserts.throws](../assert_functions/asserts.throws.md), [asserts.checkerror](../assert_functions/asserts.checkerror.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
