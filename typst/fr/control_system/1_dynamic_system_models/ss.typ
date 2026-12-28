#import "../nelson_help.typ": *

= ss <control_system:1_dynamic_system_models.ss>

Modèle en espace d'état.

== Syntaxe

- #raw("sys = ss(A, B, C, D)");
- #raw("sys = ss(A, B, C, D, TS)");
- #raw("sys = ss(D)");
- #raw("sys = ss(sysIn)");

== Argument d'entrée

/ A: Matrice d'état : matrice Nx par Nx.
/ B: Matrice d'entrée vers l'état : matrice Nx par Nu.
/ C: Matrice d'état vers sortie : matrice Ny par Nx.
/ D: Matrice de passage direct : matrice Ny par Nu.
/ TS: Temps d'échantillonnage : scalaire.
/ sysIn: Modèle SISO LTI.

== Argument de sortie

/ sys: Modèle de système en espace d'état en sortie.

== Description

Crée un modèle d'état continu à partir des matrices A, B, C et D, acceptant des matrices réelles ou complexes.

 #strong[sys(:, j) \= \[\]]; retire les entrées #strong[j]; et #strong[sys(i, :) \= \[\]]; retire les sorties #strong[i];. Un indice est un nombre, un tableau logique ou un nom de voie. Le membre de droite doit être écrit #strong[\[\]]; : une variable vide provoque une erreur.

 Quand un modèle à retards est utilisé dans #strong[feedback];, dans une somme ou dans un produit, les retards qui ne peuvent pas être déplacés vers les entrées ou les sorties sont placés dans #strong[sys.InternalDelay];. #strong[sys.IODelay]; lit ou définit le retard entre chaque entrée et chaque sortie.

 #strong[step]; et #strong[lsim]; simulent les modèles à retards internes. #strong[impulse]; et #strong[isstable]; ne les prennent pas en charge en temps continu.


== Exemples

``````matlab
A = [-15,-20; 10, 0];
B = [5; 0];
C = [0, 1];
D = 0;
sys = ss(A, B, C, D)
``````

``````matlab
num = [3 4];
den = [3 1 5];
Ts = 0.2;
sysIn = tf(num, den, Ts)
sys = ss(sysIn)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.tf>)[tf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
