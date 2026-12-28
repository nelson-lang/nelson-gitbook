# cdf2rdf

Convertit une forme diagonale complexe en forme diagonale par blocs réelle.

## 📝 Syntaxe

- [Vr, Dr] = cdf2rdf(V, D)

## 📥 Argument d'entrée

- V - matrice des vecteurs propres, telle que renvoyée par <b>eig</b>.
- D - matrice diagonale des valeurs propres d'une matrice réelle, telle que renvoyée par <b>eig</b>.

## 📤 Argument de sortie

- Vr - matrice réelle des vecteurs.
- Dr - matrice réelle diagonale par blocs.

## 📄 Description


<b>[Vr, Dr] = cdf2rdf(V, D)</b> remplace chaque paire conjuguée <b>a + bi</b>, <b>a - bi</b> de la diagonale de <b>D</b> par le bloc réel <b>[a b; -b a]</b>. Les deux colonnes correspondantes de <b>V</b> deviennent <b>sqrt(2)</b> fois les parties réelle et imaginaire de la première. 

Les valeurs propres réelles et leurs vecteurs sont conservés, et <b>A \* Vr = Vr \* Dr</b> reste vrai.

## 💡 Exemple



```matlab
A = [1 2 0; -2 1 0; 0 0 3];
[V, D] = eig(A);
[Vr, Dr] = cdf2rdf(V, D)
norm(A * Vr - Vr * Dr)
```


## 🔗 Voir aussi

[eig](../../linear_algebra/3_eigen_singular_values/eig.md), [rsf2csf](../../linear_algebra/3_eigen_singular_values/rsf2csf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
