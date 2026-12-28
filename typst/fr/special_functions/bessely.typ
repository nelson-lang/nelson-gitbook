#import "nelson_help.typ": *

= bessely <special_functions:bessely>

Fonction de Bessel de seconde espèce.

== Syntaxe

- #raw("Y = bessely(nu, Z)");
- #raw("Y = bessely(nu, Z, scale)");

== Argument d'entrée

/ nu: ordre : tableau réel.
/ Z: argument : tableau réel ou complexe.
/ scale: 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

== Argument de sortie

/ Y: fonction de Bessel de seconde espèce.

== Description

#strong[bessely(nu, Z)]; calcule la fonction de Bessel de seconde espèce Y pour chaque élément de NU et Z. Y est infinie en Z \= 0 et complexe sur l'axe réel négatif.

 Les fonctions de Bessel sont les solutions de l'équation différentielle de Bessel :

 #latex("z^2 \\frac{d^2 w}{dz^2} + z \\frac{dw}{dz} + (z^2 - \\nu^2) w = 0"); #strong[bessely(nu, Z, 1)]; retourne #strong[bessely(nu, Z) .\* exp(-abs(imag(Z)))];.

 NU et Z doivent avoir la même taille, ou l'un des deux peut être un scalaire.

 Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles.

 Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.


== Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

== Exemples

``````matlab
Y = bessely(0:3, 2.5)
``````

``````matlab
Y = bessely(1, -2)
``````

``````matlab
f = figure();
x = linspace(0.1, 20, 400);
[N, X] = meshgrid(0:2, x);
Y = bessely(N, X);
plot(x, Y);
ylim([-2, 1]);
grid on;
legend('Y_0', 'Y_1', 'Y_2');
xlabel('x');
``````


#align(center)[#image("bessely.svg")]

== Voir aussi

#nlink(<special_functions:besselj>)[besselj];, #nlink(<special_functions:besselh>)[besselh];, #nlink(<special_functions:besselk>)[besselk];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
