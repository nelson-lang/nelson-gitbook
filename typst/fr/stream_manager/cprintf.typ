#import "nelson_help.typ": *

= cprintf <stream_manager:cprintf>

Écrit du texte formatte et style vers stdout.

== Syntaxe

- #raw("cprintf()");
- #raw("cprintf(format, v1, ... , vn)");
- #raw("cprintf(style, format, v1, ... , vn)");
- #raw("R = cprintf(style, format, v1, ... , vn)");

== Argument d'entrée

/ style: un nom de style, un vecteur RGB ou une couleur hexadécimale.
/ format: une chaîne décrivant le format du texte.
/ v1, ... , vn: données à convertir et afficher selon le paramètre format.

== Argument de sortie

/ R: nombre de caractères visibles écrits vers stdout.

== Description

#strong[cprintf]; écrit du texte formatte vers stdout et applique un style quand l'interface courante prend en charge l'affichage style. La CLI basique affiche du texte brut ; la CLI avancée et la GUI peuvent rendre les styles.

 Sans argument de style, #strong[cprintf]; utilise du texte brut. Sans argument d'entrée, la fonction affiche une courte démonstration.

 Le paramètre #strong[format]; suit les mêmes règles de formatage que #strong[fprintf];.

 Les styles nommés incluent text, keywords, comments, strings, unterminatedstrings, systemcommands, errors, hyperlinks, ainsi que des noms de couleurs courants comme black, blue, cyan, green, magenta, red, yellow, white, gray, orange, pink, purple, brown et gold.

 Les noms acceptent les abréviations non ambiguës. Les variantes claires et sombres utilisent les préfixes #strong[light]; et #strong[dark];, par exemple #strong[lightblue]; ou #strong[dark-green];.

 Les couleurs RGB peuvent être données par un vecteur de trois éléments dans l'intervalle \[0, 1\] ou \[0, 255\]. Les couleurs hexadécimales acceptent #strong[\#RGB]; ou #strong[\#RRGGBB];.

 Un préfixe #strong[\*]; demande le gras. Un préfixe #strong[\_]; ou #strong[-]; demande le souligne. Les préfixes peuvent être combinés dans les deux ordres, par exemple #strong[\*\_red]; ou #strong[\_\*\#0af];.

 Limites : le rendu dépend du terminal ou de l'interface graphique ; la CLI basique et les interfaces sans style affichent du texte brut. #strong[evalc]; capture seulement le texte visible. Les fichiers et le diary ne conservent pas le style. La sortie est toujours envoyée vers stdout, jamais vers stderr.


== Exemples

Courte démonstration

``````matlab
cprintf()
``````

Texte formatte brut

``````matlab
cprintf('value: %.3f\n', pi)
``````

Couleurs nommées

``````matlab
cprintf('red', 'red text\n')
cprintf('blue', 'blue text\n')
cprintf('cy', 'cyan from an unambiguous prefix\n')
``````

Variantes claires et sombres

``````matlab
cprintf('lightgreen', 'light green\n')
cprintf('dark-blue', 'dark blue\n')
``````

Couleurs RGB

``````matlab
cprintf([1 0.4 0], 'normalized RGB\n')
cprintf([0 128 255], 'byte RGB\n')
``````

Couleurs hexadécimales

``````matlab
cprintf('#0af', 'short hex\n')
cprintf('#00aaff', 'long hex\n')
``````

Gras et souligne

``````matlab
cprintf('*red', 'bold red\n')
cprintf('_green', 'underlined green\n')
cprintf('*_dark-magenta', 'bold underlined dark magenta\n')
``````

Plusieurs lignes, Unicode et compteur

``````matlab
msg = ['accent ', char(233)];
count = cprintf('comments', 'line 1\n%s\n', msg)
``````

Capture du texte visible

``````matlab
txt = evalc('cprintf(''red'', ''captured'')')
``````


== Voir aussi

#nlink(<stream_manager:fprintf>)[fprintf];, #nlink(<stream_manager:diary>)[diary];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
