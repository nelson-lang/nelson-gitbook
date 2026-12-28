#import "nelson_help.typ": *

= bitshift <operators:bitshift>

Décale les bits d'un nombre de positions donné.

== Syntaxe

- #raw("r = bitshift(A, k)");
- #raw("r = bitshift(A, k, assumedtype)");

== Argument d'entrée

/ A: un tableau d'entiers, ou un tableau double de valeurs entières positives ou nulles.
/ k: le nombre de positions : positif vers la gauche, négatif vers la droite. Un tableau double ou entier de valeurs entières.
/ assumedtype: un nom de classe entière utilisé pour lire un double #strong[A]; (par défaut #strong['uint64'];).

== Argument de sortie

/ r: #strong[A]; décalé de #strong[k]; bits, de la même classe que #strong[A];.

== Description

#strong[r \= bitshift(A, k)]; décale les bits de #strong[A]; de #strong[k]; positions vers la gauche lorsque #strong[k]; est positif, et vers la droite lorsqu'il est négatif.

 Les bits qui dépassent la largeur de la classe entière sont perdus. Un décalage à droite d'un entier signé conserve son signe.

 Lorsque #strong[A]; est un double, le décalage est fait dans #strong[assumedtype]; (#strong[uint64]; par défaut) et le résultat reste double.

 #strong[A]; et #strong[k]; doivent avoir la même taille, ou l'un d'eux doit être un scalaire. Un #strong[k]; single n'est accepté qu'avec un #strong[A]; entier ; les #strong[A]; single et logiques ne sont pas acceptés.


== Exemple

``````matlab
bitshift(uint8(1), 0:8)
bitshift(int8(-100), -1)
bitshift(255, 4, 'uint8')
``````


== Voir aussi

#nlink(<operators:bitand>)[bitand];, #nlink(<operators:bitcmp>)[bitcmp];, #nlink(<operators:bitget>)[bitget];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
