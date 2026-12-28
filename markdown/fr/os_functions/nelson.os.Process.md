# nelson.os.Process

Lance un programme externe et echange ses entrees et sorties standard.

## 📝 Syntaxe

- p = nelson.os.Process(command)
- p = nelson.os.Process(command, arg1, ..., argN)

## 📥 Argument d'entrée

- command - chaine de caracteres: le programme a lancer.
- arg1, ..., argN - chaines de caracteres: les arguments de ligne de commande passes au programme.

## 📤 Argument de sortie

- p - objet process.

## 📄 Description


<b>nelson.os.Process</b> lance un programme externe et renvoie un objet qui echange son entree et sa sortie standard sans bloquer l'interpreteur. 

Le programme s'execute en arriere-plan. Sa sortie est mise en tampon au fur et a mesure et lue a la demande; l'entree est ecrite vers le programme a tout moment. 

Un vrai programme est lance directement sur toutes les plateformes, sans shell: sous Windows la commande est resolue via PATH et PATHEXT (un script .bat ou .cmd est execute automatiquement par l'interpreteur de commandes). 

Cette fonctionnalite n'est pas disponible dans la version WebAssembly. 

Proprietes (lues avec la notation point, par exemple <b>p.Running</b>): 

<b>Command</b>: le programme lance. 

<b>Arguments</b>: les arguments de ligne de commande, sous forme de tableau de cellules. 

<b>WorkingDirectory</b>: le repertoire de travail du programme. 

<b>ProcessId</b>: l'identifiant de processus du systeme d'exploitation. 

<b>Running</b>: vrai tant que le programme s'execute. 

<b>ExitCode</b>: le code de sortie une fois le programme termine, sinon vide. 

<b>BytesAvailable</b>: le nombre d'octets de sortie en tampon prets a etre lus. 

Methodes (appelees avec la notation point, par exemple <b>p.read()</b>): 

<b>write(data)</b>: envoie des octets vers l'entree standard du programme, depuis une chaine de caracteres ou un vecteur uint8. 

<b>read()</b>: lit et renvoie toute la sortie standard en tampon. 

<b>readline()</b>: lit et renvoie la prochaine ligne complete de sortie, ou une chaine vide quand aucune ligne n'est prete. 

<b>stderr()</b>: lit et renvoie toute la sortie d'erreur standard en tampon. 

<b>close()</b>: ferme l'entree standard pour signaler la fin de l'entree au programme. 

<b>wait(timeout)</b>: bloque jusqu'a la fin du programme ou l'expiration du delai en secondes; un delai negatif ou absent attend indefiniment. 

<b>terminate()</b>: arrete le programme et ses processus enfants. 

Utilisez <b>delete(p)</b> pour arreter le programme et liberer l'objet.

## 💡 Exemple

Lancer un programme, lire sa sortie, puis liberer l'objet.

```matlab
% un vrai programme est lance directement sur toutes les plateformes
p = nelson.os.Process('git', 'status');
p.wait(10);
disp(p.read());
disp(p.ExitCode);
delete(p);

```


## 🔗 Voir aussi

[system](../os_functions/system.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
