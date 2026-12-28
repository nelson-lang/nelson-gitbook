#import "nelson_help.typ": *

= savepath <functions_manager:savepath>

Enregistre le chemin de recherche pour les prochaines sessions.

== Syntaxe

- #raw("savepath");
- #raw("savepath(filename)");
- #raw("status = savepath()");
- #raw("status = savepath(filename)");

== Argument d'entrée

/ filename: une chaîne : nom du fichier à écrire. Un nom relatif est relatif au répertoire courant.

== Argument de sortie

/ status: un double : 0 si le chemin de recherche est enregistré, 1 si le fichier ne peut pas être écrit.

== Description

#strong[savepath]; enregistre les répertoires que vous avez ajoutés au chemin de recherche. Nelson les ajoute à nouveau au prochain démarrage.

 #strong[savepath]; sans nom de fichier écrit le fichier #strong[searchpath.conf]; dans le répertoire renvoyé par #strong[prefdir];. Ce fichier remplace celui enregistré auparavant.

 Seuls vos répertoires sont enregistrés, dans leur ordre : ceux placés avant les répertoires des modules de Nelson, puis ceux placés après. Les répertoires des modules ne sont pas enregistrés car ils dépendent de l'installation. Le répertoire #strong[userpath]; n'est pas enregistré non plus, car il a son propre réglage.

 Nelson charge les répertoires enregistrés avant d'exécuter les fichiers #strong[startup.m];. Un répertoire enregistré qui n'existe plus est ignoré avec un avertissement. Si un répertoire enregistré contient un fichier #strong[startup.m];, ce fichier est aussi exécuté.

 Les options #strong[--no-user-startup]; et #strong[--no-startup]; de l'exécutable désactivent le chargement des répertoires enregistrés.

 #strong[savepath(filename)]; écrit un fichier de fonction qui renvoie le chemin de recherche sous forme de chaîne. Nelson ne lit pas ce fichier au démarrage. Appelez la fonction et donnez son résultat à #strong[path]; pour l'appliquer.

 Quand le fichier ne peut pas être écrit, #strong[savepath]; affiche un avertissement si #strong[status]; n'est pas demandé.

 Pour revenir au chemin de recherche par défaut dans les prochaines sessions, appelez #strong[restoredefaultpath]; puis #strong[savepath];.


== Exemples

Enregistrer le chemin de recherche dans un fichier et afficher ce fichier

``````matlab
folder = [tempdir(), 'my_functions'];
mkdir(folder);
addpath(folder);
filename = [tempdir(), 'my_saved_path.m'];
status = savepath(filename)
rmpath(folder);
disp(fileread(filename))
delete(filename);
rmdir(folder);

``````

Relire le chemin de recherche depuis un fichier

``````matlab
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

``````


== Voir aussi

#nlink(<functions_manager:pathdef>)[pathdef];, #nlink(<functions_manager:addpath>)[addpath];, #nlink(<functions_manager:rmpath>)[rmpath];, #nlink(<functions_manager:path>)[path];, #nlink(<functions_manager:userpath>)[userpath];, #nlink(<functions_manager:restoredefaultpath>)[restoredefaultpath];, #nlink(<engine:startup>)[startup];, #nlink(<core:prefdir>)[prefdir];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
