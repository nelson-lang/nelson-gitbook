# asserts.warning

Vérifie qu'une commande émet l'avertissement attendu.

## 📝 Syntaxe

- asserts.warning(command, expectedWarning)
- asserts.warning(command, expectedMessage, expectedIdentifier)
- [res, msg] = asserts.warning(command, expectedWarning)

## 📥 Argument d'entrée

- command - Commande texte évaluée dans le contexte courant.
- expectedWarning - Sous-chaîne de message ou identifiant d'avertissement attendu.
- expectedMessage - Message d'avertissement attendu.
- expectedIdentifier - Identifiant d'avertissement attendu.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque la commande émet un avertissement correspondant. 

La forme a deux arguments accepte le texte du message ou l'identifiant de l'avertissement.

## 💡 Exemples

Expected warning text

```matlab
asserts.warning('warning(''Nelson:asserts:example'', ''expected warning'');', 'expected warning');
```
Capture a missing warning

```matlab
[res, msg] = asserts.warning('1 + 1', 'expected warning');
```


## 🔗 Voir aussi

[asserts.warningFree](../assert_functions/asserts.warningFree.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
