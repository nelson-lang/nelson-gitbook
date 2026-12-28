#import "nelson_help.typ": *

= airy <special_functions:airy>

Fonctions d'Airy.

== Syntaxe

- #raw("W = airy(Z)");
- #raw("W = airy(K, Z)");
- #raw("W = airy(K, Z, scale)");

== Argument d'entrée

/ K: 0 (défaut) pour Ai, 1 pour la dérivée de Ai, 2 pour Bi, 3 pour la dérivée de Bi.
/ Z: argument : tableau réel ou complexe.
/ scale: 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

== Argument de sortie

/ W: fonction d'Airy ou sa dérivée.

== Description

#strong[airy(K, Z)]; calcule la fonction d'Airy Ai (K \= 0), sa dérivée (K \= 1), la fonction d'Airy Bi (K \= 2) ou sa dérivée (K \= 3) pour chaque élément de Z. #strong[airy(Z)]; retourne Ai(Z). Ai et Bi sont les solutions de l'équation d'Airy :

 #latex("\\frac{d^2 w}{dz^2} - z w = 0"); Avec scale \= 1, Ai et sa dérivée sont multipliées par #strong[exp(2\/3 \* Z.^(3\/2))];, Bi et sa dérivée par #strong[exp(-abs(real(2\/3 \* Z.^(3\/2))))];.

 Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles.

 Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.


== Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

== Exemples

``````matlab
W = airy([-5, 0, 1.5])
``````

``````matlab
W = airy(2, [-5, 0, 5])
``````

``````matlab
f = figure();
x = linspace(-10, 2.5, 500);
plot(x, airy(0, x), x, airy(2, x));
ylim([-0.6, 1.5]);
grid on;
legend('Ai', 'Bi');
xlabel('x');
``````


#align(center)[#image("airy.svg")]

== Voir aussi

#nlink(<special_functions:besselk>)[besselk];, #nlink(<special_functions:besseli>)[besseli];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
