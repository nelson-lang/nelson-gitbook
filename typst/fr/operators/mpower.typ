#import "nelson_help.typ": *

= mpower <operators:mpower>

Puissance matricielle, opérateur ^

== Syntaxe

- #raw("C = mpower(A, B)");
- #raw("C = A ^ B");

== Argument d'entrée

/ A: une variable
/ B: une variable

== Argument de sortie

/ C: résultat de A^B

== Description

#strong[C \= mpower(A, B)]; effectue l'opération de puissance matricielle : A^B

 Les matrices carrées sparse single et sparse single complexes sont prises en charge pour les exposants entiers scalaires. Le résultat conserve le stockage sparse quand la puissance peut être calculée sans convertir la matrice en pleine.

 Pour les exposants scalaires non entiers, Nelson utilise un repli par fonction matricielle dense lorsque la classe sparse d'entrée le permet.

 Pour une matrice dense carrée #strong[A]; et un scalaire non entier #strong[p];, #strong[A^p]; est calculé à partir de la décomposition en valeurs propres de #strong[A]; : V\*D^p\/V, ou V\*D^p\*V' lorsque #strong[A]; est hermitienne. Lorsque #strong[A]; est défective (ses vecteurs propres sont singuliers à la précision de calcul), une méthode de Schur (Schur-Padé) est utilisée à la place, si bien que #strong[\[2 1; 0 2\]^0.5]; est exact. Dans ce cas, une matrice #strong[A]; réelle sans valeur propre réelle négative donne un résultat réel.

 Pour un scalaire #strong[a]; et une matrice carrée #strong[B];, #strong[a^B]; est calculé à partir de la décomposition en valeurs propres de #strong[B];.


== Exemples

``````matlab
mpower(3, 4)
3^4
``````

Puissance matricielle sparse single.

``````matlab
S = sparse(single([2 1; 0 3]));
C = S ^ 2
``````


== Voir aussi

#nlink(<operators:power>)[power];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [prise en charge des matrices sparse single et sparse single complexes.],
  [2.0.0], [méthode de Schur pour les puissances non entières des matrices défectives],
)

// Auteur: Allan CORNET
