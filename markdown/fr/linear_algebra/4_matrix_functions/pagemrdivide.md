# pagemrdivide

Division matricielle à droite page par page.

## 📝 Syntaxe

- X = pagemrdivide(B, A)
- [X, rcondA] = pagemrdivide(B, A)

## 📥 Argument d'entrée

- B - un tableau N-D single ou double.
- A - un tableau N-D single ou double avec autant de colonnes que <b>B</b>.

## 📤 Argument de sortie

- X - le tableau des solutions : <b>X(:,:,i) = B(:,:,i) / A(:,:,i)</b>.
- rcondA - un tableau 1 x 1 x pages des estimations du conditionnement réciproque des pages de <b>A</b>.

## 📄 Description


<b>X = pagemrdivide(B, A)</b> résout <b>X(:,:,i) \* A(:,:,i) = B(:,:,i)</b> pour chaque page, comme <b>mrdivide</b>. 

Les dimensions au-delà de la deuxième doivent être égales ou valoir 1 : une dimension de taille 1 est répétée pour correspondre à l'autre entrée. Aucun avertissement n'est affiché pour les pages mal conditionnées.

## 💡 Exemple



```matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
X = pagemrdivide([1 2], A)
```


## 🔗 Voir aussi

[pagemldivide](../../linear_algebra/4_matrix_functions/pagemldivide.md), [pagemtimes](../../linear_algebra/4_matrix_functions/pagemtimes.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
