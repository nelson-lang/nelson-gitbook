# residue

Décomposition en fractions simples (résidus)

## 📝 Syntaxe

- [r, p, k] = residue(b, a)
- [b, a] = residue(r, p, k)

## 📥 Argument d'entrée

- b - vecteur : coefficients du polynôme numérateur.
- a - vecteur : coefficients du polynôme dénominateur.
- r - vecteur colonne : résidus.
- p - vecteur colonne : pôles.
- k - vecteur ligne : terme direct (vide lorsque la fraction rationnelle est propre).

## 📤 Argument de sortie

- r - vecteur colonne : résidus.
- p - vecteur colonne : pôles.
- k - vecteur ligne : terme direct.

## 📄 Description


<b>residue</b> calcule la décomposition en fractions simples du rapport de deux polynômes b(s) / a(s). 

Avec deux entrées, la fonction retourne les résidus r, les pôles p et le terme direct k tels que 

b(s) / a(s) = r(1) / (s - p(1)) + ... + r(n) / (s - p(n)) + k(s). 

Pour un pôle de multiplicité m répète dans p, les termes correspondants sont r(j) / (s - p) ^ 1, ..., r(j + m - 1) / (s - p) ^ m. 

Avec trois entrées, <b>residue</b> effectue l'opération inverse et retourne le numérateur b et le dénominateur a de la fraction rationnelle équivalente.

## 💡 Exemples



```matlab
[r, p, k] = residue([1 0], [1 -3 2])
```


```matlab
[r, p, k] = residue([2 5 3 6], [1 6 11 6]);
[b, a] = residue(r, p, k)
```


## 🔗 Voir aussi

[poly](../polynomial_functions/poly.md), [roots](../polynomial_functions/roots.md), [deconv](../polynomial_functions/deconv.md).
<!--
## 👤 Auteur

Allan CORNET
-->
