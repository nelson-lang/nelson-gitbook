#import "../nelson_help.typ": *

= ss2tf <control_system:2_model_conversion_interconnection.ss2tf>

Convertit une représentation état-espace en fonction de transfert.

== Syntaxe

- #raw("[b, a] = ss2tf(A, B, C, D)");
- #raw("[b, a] = ss2tf(A, B, C, D, ni)");

== Argument d'entrée

/ A (n x n): Représente la matrice de transition d'état du système. Elle décrit comment l'état interne du système évolue dans le temps.
/ B (n x m): Décrit la cartographie entrée-état. Elle montre comment les entrées de contrôle affectent le changement de l'état du système.
/ C (p x n): Représente la cartographie état-sortie. Elle montre comment les variables d'état du système sont liées aux sorties du système.
/ D (p x m): Décrit le passage direct des entrées aux sorties. Dans de nombreux systèmes, cette matrice est nulle car il n'y a pas de passage direct.
/ ni: Indice d'entrée : scalaire entier ou 1 (par défaut).

== Argument de sortie

/ b: Coefficients du numérateur de la fonction de transfert : une ligne par sortie, avec n + 1 colonnes (les zéros de tête sont conservés).
/ a: Coefficients du dénominateur de la fonction de transfert : vecteur ligne de longueur n + 1, égal à 1 quand il n'y a pas d'état.

== Description

Convertit les matrices d'état A, B, C, D en numérateur et dénominateur d'une fonction de transfert.

 Chaque numérateur est construit à partir du gain et des zéros de sa voie : les coefficients structurellement nuls restent exactement nuls.

 Quand #strong[A]; est vide, le système est un gain statique : #strong[B]; et #strong[C]; vides prennent leurs tailles depuis #strong[D];, #strong[b]; vaut la colonne #strong[D(:, ni)]; et #strong[a]; vaut 1.


== Exemples

``````matlab
Fs = 16;
dt = 1/Fs;
Ac = [0 1 0 0; -2 0 1 0; 0 0 0 1; 1 0 -2 0];
A = expm(Ac*dt);
Bc = [0 0; 1 0; 0 0; 0 1];
B = Ac\(A-eye(4))*Bc;
C = [-2 0 1 0; 1 0 -2 0];
D = eye(2);
[b, a] = ss2tf(A, B, C, D, 2)

``````

Les numérateurs gardent leurs zéros de tête, une ligne par sortie.

``````matlab
A = [0 1; -2 -3];
B = [0; 1];
C = [1 0; 0 1];
D = [0; 0];
[b, a] = ss2tf(A, B, C, D)

``````


== Voir aussi

#nlink(<control_system:2_model_conversion_interconnection.tf2ss>)[tf2ss];, #nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.tf>)[tf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [numérateurs exacts à partir des zéros de chaque voie, zéros de tête conservés, gain statique avec A vide.],
)

// Auteur: Allan CORNET
