#import "nelson_help.typ": *

= nelson.os.Process <os_functions:nelson.os.Process>

Lance un programme externe et echange ses entrees et sorties standard.

== Syntaxe

- #raw("p = nelson.os.Process(command)");
- #raw("p = nelson.os.Process(command, arg1, ..., argN)");

== Argument d'entrée

/ command: chaine de caracteres: le programme a lancer.
/ arg1, ..., argN: chaines de caracteres: les arguments de ligne de commande passes au programme.

== Argument de sortie

/ p: objet process.

== Description

#strong[nelson.os.Process]; lance un programme externe et renvoie un objet qui echange son entree et sa sortie standard sans bloquer l'interpreteur.

 Le programme s'execute en arriere-plan. Sa sortie est mise en tampon au fur et a mesure et lue a la demande; l'entree est ecrite vers le programme a tout moment.

 Un vrai programme est lance directement sur toutes les plateformes, sans shell: sous Windows la commande est resolue via PATH et PATHEXT (un script .bat ou .cmd est execute automatiquement par l'interpreteur de commandes).

 Cette fonctionnalite n'est pas disponible dans la version WebAssembly.

 Proprietes (lues avec la notation point, par exemple #strong[p.Running];):

 #strong[Command];: le programme lance.

 #strong[Arguments];: les arguments de ligne de commande, sous forme de tableau de cellules.

 #strong[WorkingDirectory];: le repertoire de travail du programme.

 #strong[ProcessId];: l'identifiant de processus du systeme d'exploitation.

 #strong[Running];: vrai tant que le programme s'execute.

 #strong[ExitCode];: le code de sortie une fois le programme termine, sinon vide.

 #strong[BytesAvailable];: le nombre d'octets de sortie en tampon prets a etre lus.

 Methodes (appelees avec la notation point, par exemple #strong[p.read()];):

 #strong[write(data)];: envoie des octets vers l'entree standard du programme, depuis une chaine de caracteres ou un vecteur uint8.

 #strong[read()];: lit et renvoie toute la sortie standard en tampon.

 #strong[readline()];: lit et renvoie la prochaine ligne complete de sortie, ou une chaine vide quand aucune ligne n'est prete.

 #strong[stderr()];: lit et renvoie toute la sortie d'erreur standard en tampon.

 #strong[close()];: ferme l'entree standard pour signaler la fin de l'entree au programme.

 #strong[wait(timeout)];: bloque jusqu'a la fin du programme ou l'expiration du delai en secondes; un delai negatif ou absent attend indefiniment.

 #strong[terminate()];: arrete le programme et ses processus enfants.

 Utilisez #strong[delete(p)]; pour arreter le programme et liberer l'objet.


== Exemple

Lancer un programme, lire sa sortie, puis liberer l'objet.

``````matlab
% un vrai programme est lance directement sur toutes les plateformes
p = nelson.os.Process('git', 'status');
p.wait(10);
disp(p.read());
disp(p.ExitCode);
delete(p);

``````


== Voir aussi

#nlink(<os_functions:system>)[system];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
