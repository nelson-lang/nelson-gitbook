# assert

Vérifie qu'une condition est vraie.

## 📝 Syntaxe

- assert(condition)
- assert(condition, message)
- assert(condition, message, value)
- assert(condition, identifier, message)
- assert(condition, identifier, message, value)
- [res, msg] = assert(...)

## 📥 Argument d'entrée

- condition - Scalaire ou tableau logique ou numérique réel à tester. Chaque entrée doit être non nulle.
- message - Message d'échec personnalisé optionnel. Les remplacements de format sont pris en charge avec les valeurs suivantes.
- identifier - Identifiant d'erreur optionnel utilise lorsque l'assertion lève une erreur.
- value - Valeur optionnelle insérée dans le format du message.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - Message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


<b>assert</b> lève une erreur lorsque condition est fausse et qu'aucune sortie n'est demandée. 

Avec sorties, les échecs d'assertion sont retournés dans <b>res</b> et <b>msg</b> au lieu d'être levés. 

Utiliser le package <b>asserts</b> pour les helpers d'assertion qualifiés, par exemple <b>asserts.isequal(...)</b>.

## 💡 Exemples

Condition vraie

```matlab
assert(5 > 3);
```
Message personnalisé

```matlab
[res, msg] = assert(false, 'condition failed');
```
Message formaté

```matlab
[res, msg] = assert(false, 'value %.2f', 1.234);
```
Identifiant d'erreur

```matlab
[res, msg] = assert(false, 'Nelson:asserts:example', 'condition failed');
```


## 🔗 Voir aussi

[asserts.istrue](../assert_functions/asserts.istrue.md), [asserts.isfalse](../assert_functions/asserts.isfalse.md), [asserts.isequal](../assert_functions/asserts.isequal.md), [asserts.isapprox](../assert_functions/asserts.isapprox.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | ajout des messages formatés, des identifiants d'erreur et du mode avec sorties |

<!--
## 👤 Auteur

Allan CORNET
-->
