#import "../nelson_help.typ": *

= regexp <string:5_regular_expressions.regexp>

Recherche par expression régulière.

== Syntaxe

- #raw("startIndex = regexp(str, expression)");
- #raw("[startIndex, endIndex] = regexp(str, expression)");
- #raw("out = regexp(str, expression, outkey)");
- #raw("[out1, ..., outN] = regexp(str, expression, outkey1, ..., outkeyN)");
- #raw("out = regexp(..., option)");

== Argument d'entrée

/ str: vecteur de caractères, tableau de chaînes ou cellule de vecteurs de caractères.
/ expression: expression régulière.
/ outkey: 'start', 'end', 'tokenExtents', 'match', 'tokens', 'names' ou 'split'.
/ option: 'once', 'ignorecase', 'matchcase', 'emptymatch', 'dotexceptnewline', 'lineanchors' ou 'forceCellOutput'.

== Argument de sortie

/ out: indices, correspondances, jetons, structures de jetons nommés ou texte découpe.

== Description

#strong[regexp]; recherche du texte avec des expressions régulières compatibles PCRE.

 Une expression régulière décrit un motif plutôt qu'une chaîne littérale. Elle est utile lorsque le texte peut varier, par exemple pour reconnaître des identifiants, des dates, des adresses email, des nombres, des balises ou plusieurs orthographes voisines.

 La démarche habituelle consiste a repérer les parties caractéristiques du texte, a traduire chaque partie en syntaxe d'expression régulière, puis a appeler #strong[regexp]; avec la clé de sortie adaptée.

 Par défaut, #strong[regexp]; renvoie les indices de début, bases sur 1, de toutes les correspondances sans recouvrement. La recherche reprend après la fin de la correspondance précédente. L'option #strong['once']; arrête la recherche après la première correspondance.

 Métacaractères courants :

 

#table(
  columns: 3,
  [Motif], [Signification], [Exemple], 
  [.], [n'importe quel caractère], [#strong['a.c']; reconnait #strong['abc']; et #strong['axc'];], 
  [\[abc\]], [un caractère parmi un ensemble], [#strong['\[ch\]at']; reconnait #strong['cat']; ou #strong['hat'];], 
  [\[^abc\]], [un caractère absent de l'ensemble], [#strong['\[^0-9\]']; reconnait un caractère qui n'est pas un chiffre], 
  [\[a-z\]], [un caractère dans une plage], [#strong['\[A-Z\]+']; reconnait des lettres majuscules], 
  [\\w, \\W], [caractère de mot ou caractère qui n'est pas de mot], [#strong['\\w+']; reconnait des mots et des identifiants], 
  [\\d, \\D], [chiffre ou non-chiffre], [#strong['\\d{4}']; reconnait quatre chiffres], 
  [\\s, \\S], [espace blanc ou caractère non blanc], [#strong['\\w+\\s+\\w+']; reconnait deux mots séparés par des espaces], 
)
 Les quantificateurs indiquent combien de fois l'expression précédente peut apparaître.

 

#table(
  columns: 2,
  [Motif], [Signification], 
  [expr\*], [zéro fois ou plus], 
  [expr+], [une fois ou plus], 
  [expr?], [zéro ou une fois], 
  [expr{m,n}], [au moins #strong[m]; fois et au plus #strong[n]; fois], 
  [expr{m,}], [au moins #strong[m]; fois], 
  [expr{n}], [exactement #strong[n]; fois], 
)
 Les quantificateurs sont avides par défaut. Ajoutez #strong[?]; après un quantificateur pour une correspondance minimale, par exemple #strong['.\*?'];. Ajoutez #strong[+]; après un quantificateur pour une correspondance possessive, par exemple #strong['.\*+'];.

 Les groupes contrôlent les jetons et les alternatives.

 

#table(
  columns: 2,
  [Motif], [Signification], 
  [(expr)], [groupe et capture un jeton], 
  [(?:expr)], [groupe sans capturer de jeton], 
  [(?\<nom\>expr)], [capture un jeton nommé], 
  [(expr1|expr2)], [reconnait l'une des deux expressions], 
  [\\1, \\2, ...], [reconnait le même texte qu'un jeton déjà capturé], 
)
 Les ancres et assertions reconnaissent des positions plutôt que des caractères.

 

#table(
  columns: 2,
  [Motif], [Signification], 
  [^, \$], [début et fin du texte, ou début et fin de ligne avec #strong['lineanchors'];], 
  [\\\<, \\\>], [début et fin d'un mot], 
  [\\b, \\B], [frontière de mot ou absence de frontière de mot], 
  [(?\=expr), (?!expr)], [anticipation positive ou négative], 
  [(?\<\=expr), (?\<!expr)], [retour arrière positif ou négatif], 
)
 Utilisez #strong['ignorecase']; pour ignorer la casse, #strong['dotexceptnewline']; pour que #strong[.]; ne reconnaisse pas les retours a la ligne, #strong['lineanchors']; pour appliquer #strong[^]; et #strong[\$]; ligne par ligne, et #strong['forceCellOutput']; pour forcer les résultats scalaires dans des cellules.


== Exemples

Trouver les indices de début et le texte reconnu.

``````matlab

regexp('bat cat coat', 'c[aeiou]+t')
regexp('She sells sea shells.', '[Ss]h.', 'match')
regexp('01/11/2000', '(?<month>\d+)/(?<day>\d+)/(?<year>\d+)', 'names')

``````

Reconnaître plusieurs unités de vitesse avec une seule expression.

``````matlab

txt = ['The train traveled at 250 kilometers per hour ', ...
       'and the car traveled at 120 km/h.'];
pattern = 'k(ilo)?m(eters)?(/|\sper\s)h(r|our)?';
regexp(txt, pattern, 'match')

``````

Extraire des adresses email depuis une cellule de texte.

``````matlab

contacts = {'Harry  hparker@hmail.com'; ...
            'Janice jan_stephens@horizon.net'; ...
            'Jason  jason_blake@mymail.com'};
email = '[a-z_]+@[a-z]+\.(com|net)';
regexp(contacts, email, 'match')

``````

Utiliser des jetons, des jetons nommés et le decoupage.

``````matlab

regexp('3.14', '(\d+)\.(\d+)', 'tokens', 'once')
regexp('color: blue', '(?<key>\w+):\s*(?<value>\w+)', 'names')
regexp('one, two; three', '[,;]\s*', 'split')

``````


== Voir aussi

#nlink(<string:5_regular_expressions.regexpi>)[regexpi];, #nlink(<string:5_regular_expressions.regexprep>)[regexprep];, #nlink(<string:5_regular_expressions.regexptranslate>)[regexptranslate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.17.0], [version initiale],
)

// Auteur: Allan CORNET
