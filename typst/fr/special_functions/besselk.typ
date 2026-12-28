#import "nelson_help.typ": *

= besselk <special_functions:besselk>

Fonction de Bessel modifiée de seconde espèce.

== Syntaxe

- #raw("K = besselk(nu, Z)");
- #raw("K = besselk(nu, Z, scale)");

== Argument d'entrée

/ nu: ordre : tableau réel.
/ Z: argument : tableau réel ou complexe.
/ scale: 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

== Argument de sortie

/ K: fonction de Bessel modifiée de seconde espèce.

== Description

#strong[besselk(nu, Z)]; calcule la fonction de Bessel modifiée de seconde espèce K pour chaque élément de NU et Z. K est paire en l'ordre : besselk(-nu, Z) est égal à besselk(nu, Z).

 Les fonctions de Bessel modifiées sont les solutions de l'équation de Bessel modifiée :

 #latex("z^2 \\frac{d^2 w}{dz^2} + z \\frac{dw}{dz} - (z^2 + \\nu^2) w = 0"); #strong[besselk(nu, Z, 1)]; retourne #strong[besselk(nu, Z) .\* exp(Z)];, ce qui évite le soupassement pour les grands arguments.

 NU et Z doivent avoir la même taille, ou l'un des deux peut être un scalaire.

 Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles.

 Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.


== Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

== Exemples

``````matlab
K = besselk(0:3, 2.5)
``````

``````matlab
K = besselk(0.5, 1000, 1)
``````

``````matlab
f = figure();
x = linspace(0.05, 4, 400);
[N, X] = meshgrid(0:2, x);
K = besselk(N, X);
plot(x, K);
ylim([0, 5]);
grid on;
legend('K_0', 'K_1', 'K_2');
xlabel('x');
``````


#align(center)[#image("besselk.svg")]

== Voir aussi

#nlink(<special_functions:besseli>)[besseli];, #nlink(<special_functions:bessely>)[bessely];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
