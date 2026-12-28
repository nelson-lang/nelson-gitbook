# mpower

Puissance matricielle, opérateur ^

## 📝 Syntaxe

- C = mpower(A, B)
- C = A ^ B

## 📥 Argument d'entrée

- A - une variable
- B - une variable

## 📤 Argument de sortie

- C - résultat de A^B

## 📄 Description


<b>C = mpower(A, B)</b> effectue l'opération de puissance matricielle : A^B 

Les matrices carrées sparse single et sparse single complexes sont prises en charge pour les exposants entiers scalaires. Le résultat conserve le stockage sparse quand la puissance peut être calculée sans convertir la matrice en pleine. 

Pour les exposants scalaires non entiers, Nelson utilise un repli par fonction matricielle dense lorsque la classe sparse d'entrée le permet. 

Pour une matrice dense carrée <b>A</b> et un scalaire non entier <b>p</b>, <b>A^p</b> est calculé à partir de la décomposition en valeurs propres de <b>A</b> : V\*D^p/V, ou V\*D^p\*V' lorsque <b>A</b> est hermitienne. Lorsque <b>A</b> est défective (ses vecteurs propres sont singuliers à la précision de calcul), une méthode de Schur (Schur-Padé) est utilisée à la place, si bien que <b>[2 1; 0 2]^0.5</b> est exact. Dans ce cas, une matrice <b>A</b> réelle sans valeur propre réelle négative donne un résultat réel. 

Pour un scalaire <b>a</b> et une matrice carrée <b>B</b>, <b>a^B</b> est calculé à partir de la décomposition en valeurs propres de <b>B</b>.

## 💡 Exemples



```matlab
mpower(3, 4)
3^4
```
Puissance matricielle sparse single.

```matlab
S = sparse(single([2 1; 0 3]));
C = S ^ 2
```


## 🔗 Voir aussi

[power](../operators/power.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | prise en charge des matrices sparse single et sparse single complexes. |
| 2.0.0   | méthode de Schur pour les puissances non entières des matrices défectives |

<!--
## 👤 Auteur

Allan CORNET
-->
