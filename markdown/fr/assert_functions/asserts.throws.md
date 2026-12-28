# asserts.throws

Vérifie qu'une commande génère une erreur contenant le texte attendu.

## 📝 Syntaxe

- asserts.throws(command, expectedSubstring)
- asserts.throws(command, expectedSubstring, expectedIdentifier)
- [res, msg] = asserts.throws(command, expectedSubstring)

## 📥 Argument d'entrée

- command - Commande texte évaluée dans le contexte courant.
- expectedSubstring - Sous-chaîne attendue dans le message d'erreur.
- expectedIdentifier - Identifiant d'erreur attendu optionnel.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque la commande lève une erreur dont le message contient expectedSubstring. 

Utiliser asserts.checkerror lorsque le message complet doit correspondre.

## 💡 Exemples

Expected error substring

```matlab
asserts.throws('cos', 'Not enough input arguments.');
```
Capture missing error

```matlab
[res, msg] = asserts.throws('1 + 1', 'unused');
```


## 🔗 Voir aussi

[asserts.checkerror](../assert_functions/asserts.checkerror.md), [asserts.noError](../assert_functions/asserts.noError.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
