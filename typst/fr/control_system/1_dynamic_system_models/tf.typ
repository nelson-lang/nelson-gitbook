#import "../nelson_help.typ": *

= tf <control_system:1_dynamic_system_models.tf>

Construit un modèle de fonction de transfert.

== Syntaxe

- #raw("sys = tf()");
- #raw("sys = tf('s')");
- #raw("sys = tf(numerator, denominator)");
- #raw("sys = tf(numerator, denominator, Ts)");

== Argument d'entrée

/ numerator: coefficients polynomiaux : un vecteur ligne ou un tableau de cellules de vecteurs lignes.
/ denominator: coefficients polynomiaux : un vecteur ligne ou un tableau de cellules de vecteurs lignes.
/ Ts: Temps d'échantillonnage Ts, par défaut : en secondes
/ sysIn: Modèle LTI.

== Argument de sortie

/ sys: Modèle de système de fonction de transfert en sortie.

== Description

Crée un modèle de fonction de transfert continu ou discret à partir des coefficients du numérateur et du dénominateur, et d'un temps d'échantillonnage optionnel.

 #strong[sys(:, j) \= \[\]]; retire les entrées #strong[j]; et #strong[sys(i, :) \= \[\]]; retire les sorties #strong[i];. Un indice est un nombre, un tableau logique ou un nom de voie. Le membre de droite doit être écrit #strong[\[\]]; : une variable vide provoque une erreur.


== Exemples

``````matlab
numerator = 10;
denominator = [20, 33, 44];
sys = tf(numerator, denominator)
``````

``````matlab
numerator = 10;
denominator = [20, 33, 44];
Ts = 1.5;
sys = tf(numerator, denominator, Ts)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.ss>)[ss];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
