# executable

Exécutables pour démarrer le logiciel Nelson.

## 📝 Syntaxe

- nelson arg1 ... argn
- nelson-cli arg1 ... argn
- nelson-adv-cli arg1 ... argn
- nelson-gui arg1 ... argn
- nelson --webview [--url hote] [--port port]
- nelson --web [--url hote] [--port port]
- nelson-webview [--web] [--url hote] [--port port]
- nelson-cli options -- user\_arg1 ... user\_argn

## 📥 Argument d'entrée

- --cli - sélectionne <b>nelson-cli</b> quand l'option est passée au lanceur <b>nelson</b>.
- --adv-cli - sélectionne <b>nelson-adv-cli</b> quand l'option est passée au lanceur <b>nelson</b>.
- --gui - sélectionne <b>nelson-gui</b> quand l'option est passée au lanceur <b>nelson</b>.
- --webview - sélectionne <b>nelson-webview</b> en mode webview desktop quand l'option est passée au lanceur <b>nelson</b>. Passée directement a <b>nelson-adv-cli</b>, c'est au contraire une option qui rend les figures avec le backend web (RenderWeb), sans fenêtre figure Qt, tout en conservant le REPL terminal.
- --web - sélectionne <b>nelson-webview</b> en mode serveur HTTP quand l'option est passée au lanceur <b>nelson</b>. La même option sélectionne le mode serveur pour l'exécutable direct <b>nelson-webview</b>.
- --url hôte - fixe l'hôte HTTP. Cette option est validé uniquement avec <b>--web</b>, <b>--webview</b>, ou l'exécutable direct <b>nelson-webview</b>.
- --port port - fixe le port web entre 1 et 65535. Cette option est validé uniquement avec <b>--web</b>, <b>--webview</b>, ou l'exécutable direct <b>nelson-webview</b>.
- -- - arrête l'analyse des options Nelson. Les arguments après ce séparateur sont renvoyés par <b>argv('user')</b>.
- -e, --execute command - exécute une commande Nelson après le démarrage. Les options <b>-e</b> et <b>-f</b> sont mutuellement exclusives.
- -f, --file filename - exécute un fichier script Nelson après le démarrage. Les options <b>-e</b> et <b>-f</b> sont mutuellement exclusives.
- -F, --file-ipc filename - exécute un fichier script Nelson dans un processus Nelson existant ou en crée un. Mode GUI uniquement.
- --help, -h - affiche l'aide des options du programme.
- --version, -v - renvoie la version de Nelson.
- --vscode - active le mode Visual Studio Code.
- --open, -o filename1 [filename2 ...] - ouvre un ou plusieurs fichiers valides existants dans l'éditeur de texte. Mode GUI uniquement.
- --mat, -m filename1 [filename2 ...] - charge un ou plusieurs fichiers .nh5 ou .mat valides existants.
- --no-startup - désactive le script principal de démarrage de Nelson.
- --no-user-modules - désactive le chargement des modules utilisateur.
- --no-user-startup - désactive le script de démarrage utilisateur et le chemin de recherche enregistré par <b>savepath</b>.
- --minimize - minimise la fenêtre principale. Mode GUI uniquement.
- --no-ipc - désactive les fonctionnalités interprocessus.
- --without-file-watcher - désactive la surveillance de fichiers pour cette session.
- --no-audio - désactive le code de démarrage du module audio.
- --without-python - désactive le code de démarrage du module python\_engine.
- --language, -l lang - fixe la langue de la session. Actuellement, lang peut être : fr\_FR en\_US.
- --quiet, -q - démarre sans afficher la bannière ni la version.
- --timeout seconds - termine le processus Nelson après le nombre positif de secondes indiqué.

## 📄 Description


<b>nelson-cli</b> : terminal basique, sans dépendance au framework gui, sans historique, sans complétion. 

<b>nelson-adv-cli</b> : terminal avance, sans console graphique, historique et complétion disponibles. 

<b>nelson-gui</b> : console graphique, historique et complétion disponibles. 

<b>nelson --webview</b> et <b>nelson-webview</b> ouvrent une webview desktop native par défaut avec un port localhost privé qui n'est pas affiché. Fournir <b>--url</b> ou <b>--port</b> garde la webview ouverte et publie la même session a l'adresse HTTP sélectionnée. Si la webview native est indisponible, Nelson s'arrête avec une erreur. 

<b>nelson --web</b> et <b>nelson-webview --web</b> démarrent un serveur HTTP sans ouvrir de fenêtre desktop et affichent l'URL servie. 

Les sélecteurs de mode <b>--cli</b>, <b>--adv-cli</b>, <b>--gui</b>, <b>--webview</b> et le <b>--web</b> du lanceur sont validés uniquement pour le lanceur générique <b>nelson</b>. Les exécutables directs comme <b>nelson-cli</b>, <b>nelson-adv-cli</b> et <b>nelson-gui</b> les refusent avant <b>--</b>. La seule exception est <b>nelson-adv-cli --webview</b>, ou <b>--webview</b> est accepté comme option qui bascule le backend des figures vers le rendu web (RenderWeb). 

Après <b>--</b>, les sélecteurs de mode sont des arguments utilisateur normaux et peuvent être lus avec <b>argv('user')</b>. 

Les arguments de démarrage de modules comme <b>--no-audio</b> et <b>--without-python</b> restent visibles dans <b>argv()</b> pour compatibilité. Les nouveaux constructeurs de commandes doivent placer les arguments utilisateur après <b>--</b> et les lire avec <b>argv('user')</b>. 

Les guillemets utilisés pour grouper les arguments sont interprétés par le système d'exploitation ou le shell avant le démarrage de Nelson. Utiliser une forme portable comme <b>nelson-cli -e "disp('hello world'); quit"</b>. 

Si Nelson est installé sur Windows, la variable d'environnement <b>NELSON\_RUNTIME\_PATH</b> est définie et peut être utilisée pour appeler <b>"%NELSON\_RUNTIME\_PATH%\\nelson.bat"</b>.

## 💡 Exemples



```matlab
nelson-adv-cli -q -e "a = 1 + 2"
```


```matlab
nelson-cli -e "disp(argv('user')); quit" -- "a b" "c d"
```


```matlab
nelson-gui --help
```


## 🔗 Voir aussi

[argv](../engine/argv.md), [startup](../engine/startup.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 1.4.0   | --without-python added |
| 1.11.0   | About NELSON_RUNTIME_PATH environment variable added |
| 1.11.0   | --vscode argument |
| 2.0.0   | options de ligne de commande standardisées : les sélecteurs de mode utilisent désormais la forme a double tiret (--cli, --adv-cli, --gui) et les options en plusieurs mots utilisent le kebab-case (--no-startup, --no-user-startup, --no-user-modules, --no-ipc, --no-audio, --without-file-watcher, --without-python, --without-julia) |

<!--
## 👤 Auteur

Allan CORNET
-->
