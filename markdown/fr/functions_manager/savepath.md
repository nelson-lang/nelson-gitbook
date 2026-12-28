# savepath

Enregistre le chemin de recherche pour les prochaines sessions.

## 📝 Syntaxe

- savepath
- savepath(filename)
- status = savepath()
- status = savepath(filename)

## 📥 Argument d'entrée

- filename - une chaîne : nom du fichier à écrire. Un nom relatif est relatif au répertoire courant.

## 📤 Argument de sortie

- status - un double : 0 si le chemin de recherche est enregistré, 1 si le fichier ne peut pas être écrit.

## 📄 Description


<b>savepath</b> enregistre les répertoires que vous avez ajoutés au chemin de recherche. Nelson les ajoute à nouveau au prochain démarrage. 

<b>savepath</b> sans nom de fichier écrit le fichier <b>searchpath.conf</b> dans le répertoire renvoyé par <b>prefdir</b>. Ce fichier remplace celui enregistré auparavant. 

Seuls vos répertoires sont enregistrés, dans leur ordre : ceux placés avant les répertoires des modules de Nelson, puis ceux placés après. Les répertoires des modules ne sont pas enregistrés car ils dépendent de l'installation. Le répertoire <b>userpath</b> n'est pas enregistré non plus, car il a son propre réglage. 

Nelson charge les répertoires enregistrés avant d'exécuter les fichiers <b>startup.m</b>. Un répertoire enregistré qui n'existe plus est ignoré avec un avertissement. Si un répertoire enregistré contient un fichier <b>startup.m</b>, ce fichier est aussi exécuté. 

Les options <b>--no-user-startup</b> et <b>--no-startup</b> de l'exécutable désactivent le chargement des répertoires enregistrés. 

<b>savepath(filename)</b> écrit un fichier de fonction qui renvoie le chemin de recherche sous forme de chaîne. Nelson ne lit pas ce fichier au démarrage. Appelez la fonction et donnez son résultat à <b>path</b> pour l'appliquer. 

Quand le fichier ne peut pas être écrit, <b>savepath</b> affiche un avertissement si <b>status</b> n'est pas demandé. 

Pour revenir au chemin de recherche par défaut dans les prochaines sessions, appelez <b>restoredefaultpath</b> puis <b>savepath</b>.

## 💡 Exemples

Enregistrer le chemin de recherche dans un fichier et afficher ce fichier

```matlab
folder = [tempdir(), 'my_functions'];
mkdir(folder);
addpath(folder);
filename = [tempdir(), 'my_saved_path.m'];
status = savepath(filename)
rmpath(folder);
disp(fileread(filename))
delete(filename);
rmdir(folder);

```
Relire le chemin de recherche depuis un fichier

```matlab
previous = path();
folder = [tempdir(), 'my_functions'];
mkdir(folder);
addpath(folder);
filename = [tempdir(), 'my_saved_path.m'];
savepath(filename);
path(previous);
run_folder = cd(tempdir());
p = my_saved_path();
cd(run_folder);
contains(p, 'my_functions')
delete(filename);
rmdir(folder);

```


## 🔗 Voir aussi

[pathdef](../functions_manager/pathdef.md), [addpath](../functions_manager/addpath.md), [rmpath](../functions_manager/rmpath.md), [path](../functions_manager/path.md), [userpath](../functions_manager/userpath.md), [restoredefaultpath](../functions_manager/restoredefaultpath.md), [startup](../engine/startup.md), [prefdir](../core/prefdir.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
