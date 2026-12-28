#import "nelson_help.typ": *

= debug adapter <debugger:debug_adapter>

Deboguer des fichiers Nelson depuis un editeur via le Debug Adapter Protocol.

== Syntaxe

- #raw("nelson-adv-cli --dap");
- #raw("nelson-adv-cli --notebook-kernel --dap-port port");

== Description

La ligne de commande avancee lancee avec #strong[--dap]; pilote l'interpreteur sur son entree et sa sortie standard comme un canal Debug Adapter Protocol. Un editeur qui parle ce protocole lance le processus, pose des points d'arret, execute un fichier et avance pas a pas, en utilisant le meme debogueur moteur que #strong[dbstop];, #strong[dbstep]; et #strong[dbcont];.

 Le canal est sans fenetre: les figures sont rendues sans fenetre et aucune invite ni banniere n'est affichee, la sortie ne transporte donc que des trames du protocole.

 Les fonctions prises en charge sont les points d'arret, les points d'arret conditionnels, le pas entrant, le pas principal, le pas sortant, la reprise, la pause, la pile d'appels, les variables locales de la portee courante, l'evaluation d'expressions pour la liste de surveillance et pour les bulles d'aide, et les arrets sur erreurs interceptees ou non.

 L'option #strong[--dap-port]; ajoute un canal Debug Adapter a un noyau notebook lance avec #strong[--notebook-kernel];. Le noyau ecoute sur le port indique sur l'interface locale (127.0.0.1) et sert le protocole via une socket TCP, tandis que les cellules du notebook continuent sur le canal d'entree et de sortie standard. Un editeur se connecte au port pour deboguer une cellule sur le meme interpreteur vivant que le noyau pilote deja, de sorte que les points d'arret, la pile d'appels et les variables refletent la session en cours.

 Le canal de debogage se reconnecte: quand l'editeur se detache, le noyau efface les points d'arret de debogage, reprend toute cellule en pause et continue a servir, et une connexion ulterieure reutilise le meme port. La valeur du port est un nombre entre 1 et 65535.

 Ce mode est utilise par l'extension Nelson pour Visual Studio Code pour fournir son interface de debogage; le mode lui-meme est independant de l'editeur.


== Exemple

Poser un point d'arret, puis lancer le fichier depuis le debogueur de l'editeur.

``````matlab

function z = buggy(x)
  n = length(x);
  z = (1:n) / x';
end

dbstop in buggy at 2

``````


== Voir aussi

#nlink(<debugger:dbstop>)[dbstop];, #nlink(<debugger:dbstep>)[dbstep];, #nlink(<debugger:dbcont>)[dbcont];, #nlink(<debugger:dbstack>)[dbstack];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
