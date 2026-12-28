# asserts.fail

Force un échec d'assertion.

## 📝 Syntaxe

- asserts.fail()
- asserts.fail(message)
- [res, msg] = asserts.fail(message)

## 📥 Argument d'entrée

- message - Message d'échec personnalisé optionnel.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


Utiliser cette assertion pour marquer un chemin d'exécution qui ne doit pas être atteint. 

Avec sorties, aucune erreur n'est levée et res vaut false.

## 💡 Exemples

Capture a forced failure

```matlab
[res, msg] = asserts.fail('unreachable branch');
```
Raise a forced failure

```matlab
try; asserts.fail('unreachable branch'); catch ME; disp(ME.message); end
```


## 🔗 Voir aussi

[asserts.istrue](../assert_functions/asserts.istrue.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
