#import "nelson_help.typ": *

= executable <engine:executable>

Exécutables pour démarrer le logiciel Nelson.

== Syntaxe

- #raw("nelson arg1 ... argn");
- #raw("nelson-cli arg1 ... argn");
- #raw("nelson-adv-cli arg1 ... argn");
- #raw("nelson-gui arg1 ... argn");
- #raw("nelson --webview [--url hote] [--port port]");
- #raw("nelson --web [--url hote] [--port port]");
- #raw("nelson-webview [--web] [--url hote] [--port port]");
- #raw("nelson-cli options -- user_arg1 ... user_argn");

== Argument d'entrée

/ --cli: sélectionne #strong[nelson-cli]; quand l'option est passée au lanceur #strong[nelson];.
/ --adv-cli: sélectionne #strong[nelson-adv-cli]; quand l'option est passée au lanceur #strong[nelson];.
/ --gui: sélectionne #strong[nelson-gui]; quand l'option est passée au lanceur #strong[nelson];.
/ --webview: sélectionne #strong[nelson-webview]; en mode webview desktop quand l'option est passée au lanceur #strong[nelson];. Passée directement a #strong[nelson-adv-cli];, c'est au contraire une option qui rend les figures avec le backend web (RenderWeb), sans fenêtre figure Qt, tout en conservant le REPL terminal.
/ --web: sélectionne #strong[nelson-webview]; en mode serveur HTTP quand l'option est passée au lanceur #strong[nelson];. La même option sélectionne le mode serveur pour l'exécutable direct #strong[nelson-webview];.
/ --url hôte: fixe l'hôte HTTP. Cette option est validé uniquement avec #strong[--web];, #strong[--webview];, ou l'exécutable direct #strong[nelson-webview];.
/ --port port: fixe le port web entre 1 et 65535. Cette option est validé uniquement avec #strong[--web];, #strong[--webview];, ou l'exécutable direct #strong[nelson-webview];.
/ --: arrête l'analyse des options Nelson. Les arguments après ce séparateur sont renvoyés par #strong[argv('user')];.
/ -e, --execute command: exécute une commande Nelson après le démarrage. Les options #strong[-e]; et #strong[-f]; sont mutuellement exclusives.
/ -f, --file filename: exécute un fichier script Nelson après le démarrage. Les options #strong[-e]; et #strong[-f]; sont mutuellement exclusives.
/ -F, --file-ipc filename: exécute un fichier script Nelson dans un processus Nelson existant ou en crée un. Mode GUI uniquement.
/ --help, -h: affiche l'aide des options du programme.
/ --version, -v: renvoie la version de Nelson.
/ --vscode: active le mode Visual Studio Code.
/ --open, -o filename1 \[filename2 ...\]: ouvre un ou plusieurs fichiers valides existants dans l'éditeur de texte. Mode GUI uniquement.
/ --mat, -m filename1 \[filename2 ...\]: charge un ou plusieurs fichiers .nh5 ou .mat valides existants.
/ --no-startup: désactive le script principal de démarrage de Nelson.
/ --no-user-modules: désactive le chargement des modules utilisateur.
/ --no-user-startup: désactive le script de démarrage utilisateur et le chemin de recherche enregistré par #strong[savepath];.
/ --minimize: minimise la fenêtre principale. Mode GUI uniquement.
/ --no-ipc: désactive les fonctionnalités interprocessus.
/ --without-file-watcher: désactive la surveillance de fichiers pour cette session.
/ --no-audio: désactive le code de démarrage du module audio.
/ --without-python: désactive le code de démarrage du module python\_engine.
/ --language, -l lang: fixe la langue de la session. Actuellement, lang peut être : fr\_FR en\_US.
/ --quiet, -q: démarre sans afficher la bannière ni la version.
/ --timeout seconds: termine le processus Nelson après le nombre positif de secondes indiqué.

== Description

#strong[nelson-cli]; : terminal basique, sans dépendance au framework gui, sans historique, sans complétion.

 #strong[nelson-adv-cli]; : terminal avance, sans console graphique, historique et complétion disponibles.

 #strong[nelson-gui]; : console graphique, historique et complétion disponibles.

 #strong[nelson --webview]; et #strong[nelson-webview]; ouvrent une webview desktop native par défaut avec un port localhost privé qui n'est pas affiché. Fournir #strong[--url]; ou #strong[--port]; garde la webview ouverte et publie la même session a l'adresse HTTP sélectionnée. Si la webview native est indisponible, Nelson s'arrête avec une erreur.

 #strong[nelson --web]; et #strong[nelson-webview --web]; démarrent un serveur HTTP sans ouvrir de fenêtre desktop et affichent l'URL servie.

 Les sélecteurs de mode #strong[--cli];, #strong[--adv-cli];, #strong[--gui];, #strong[--webview]; et le #strong[--web]; du lanceur sont validés uniquement pour le lanceur générique #strong[nelson];. Les exécutables directs comme #strong[nelson-cli];, #strong[nelson-adv-cli]; et #strong[nelson-gui]; les refusent avant #strong[--];. La seule exception est #strong[nelson-adv-cli --webview];, ou #strong[--webview]; est accepté comme option qui bascule le backend des figures vers le rendu web (RenderWeb).

 Après #strong[--];, les sélecteurs de mode sont des arguments utilisateur normaux et peuvent être lus avec #strong[argv('user')];.

 Les arguments de démarrage de modules comme #strong[--no-audio]; et #strong[--without-python]; restent visibles dans #strong[argv()]; pour compatibilité. Les nouveaux constructeurs de commandes doivent placer les arguments utilisateur après #strong[--]; et les lire avec #strong[argv('user')];.

 Les guillemets utilisés pour grouper les arguments sont interprétés par le système d'exploitation ou le shell avant le démarrage de Nelson. Utiliser une forme portable comme #strong[nelson-cli -e "disp('hello world'); quit"];.

 Si Nelson est installé sur Windows, la variable d'environnement #strong[NELSON\_RUNTIME\_PATH]; est définie et peut être utilisée pour appeler #strong["%NELSON\_RUNTIME\_PATH%\\nelson.bat"];.


== Exemples

``````matlab
nelson-adv-cli -q -e "a = 1 + 2"
``````

``````matlab
nelson-cli -e "disp(argv('user')); quit" -- "a b" "c d"
``````

``````matlab
nelson-gui --help
``````


== Voir aussi

#nlink(<engine:argv>)[argv];, #nlink(<engine:startup>)[startup];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [1.4.0], [--without-python added],
  [1.11.0], [About NELSON\_RUNTIME\_PATH environment variable added],
  [1.11.0], [--vscode argument],
  [2.0.0], [options de ligne de commande standardisées : les sélecteurs de mode utilisent désormais la forme a double tiret (--cli, --adv-cli, --gui) et les options en plusieurs mots utilisent le kebab-case (--no-startup, --no-user-startup, --no-user-modules, --no-ipc, --no-audio, --without-file-watcher, --without-python, --without-julia)],
)

// Auteur: Allan CORNET
