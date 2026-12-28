#import "nelson_help.typ": *

= besselj <special_functions:besselj>

Fonction de Bessel de première espèce.

== Syntaxe

- #raw("J = besselj(nu, Z)");
- #raw("J = besselj(nu, Z, scale)");

== Argument d'entrée

/ nu: ordre : tableau réel.
/ Z: argument : tableau réel ou complexe.
/ scale: 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

== Argument de sortie

/ J: fonction de Bessel de première espèce.

== Description

#strong[besselj(nu, Z)]; calcule la fonction de Bessel de première espèce J pour chaque élément de NU et Z.

 Les fonctions de Bessel sont les solutions de l'équation différentielle de Bessel :

 #latex("z^2 \\frac{d^2 w}{dz^2} + z \\frac{dw}{dz} + (z^2 - \\nu^2) w = 0"); #strong[besselj(nu, Z, 1)]; retourne #strong[besselj(nu, Z) .\* exp(-abs(imag(Z)))];.

 NU et Z doivent avoir la même taille, ou l'un des deux peut être un scalaire.

 Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles.

 Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.


== Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

== Exemples

``````matlab
J = besselj(0:3, 2.5)
``````

``````matlab
J = besselj(0.5, [1, -1, 2 + 3i])
``````

``````matlab
f = figure();
x = linspace(0, 20, 400);
[N, X] = meshgrid(0:3, x);
J = besselj(N, X);
plot(x, J);
grid on;
legend('J_0', 'J_1', 'J_2', 'J_3');
xlabel('x');
``````


#align(center)[#image("besselj.svg")]

== Voir aussi

#nlink(<special_functions:bessely>)[bessely];, #nlink(<special_functions:besselh>)[besselh];, #nlink(<special_functions:besseli>)[besseli];, #nlink(<special_functions:airy>)[airy];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
