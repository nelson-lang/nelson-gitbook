#import "nelson_help.typ": *

= fprintf <stream_manager:fprintf>

Écrit des données dans un fichier.

== Syntaxe

- #raw("fprintf(format, v1, ... , vn)");
- #raw("fprintf(fid, format, v1, ... , vn)");
- #raw("R = fprintf(fid, format, v1, ... , vn)");

== Argument d'entrée

/ fid: a file descriptor
/ format: a string describing the format to used\_function.
/ v1, ... , vn: data to convert and print according to the previous format parameter.

== Argument de sortie

/ R: un entier : nombre d'octets écrits dans un fichier, ou nombre de caractères visibles affichés a l'écran.

== Description

Écrit des données au format texte dans le fichier spécifié par le descripteur de fichier fid.

 L'encodage des caractères utilise le paramètre #strong[fopen];.

 Si fid vaut 1, la sortie est redirigée vers stdout.

 Si fid vaut 2, la sortie est redirigée vers stderr.

 Lorsque la sortie est envoyée a l'écran, les séquences d'échappement ANSI SGR peuvent styliser le texte : gras, italique, souligne, barre, couleurs de premier plan et couleurs d'arrière-plan. Ces séquences sont interprétées pour l'affichage stdout et stderr, mais elles sont écrites telles quelles lorsque la sortie est envoyée dans un fichier.

 Le paramètre #strong[format]; suit la syntaxe C de #strong[fprintf];.

 

#table(
  columns: 3,
  [Value type], [format], [comment], 
  [Integer], [%i], [base 10], 
  [Integer signed], [%d], [base 10], 
  [Integer unsigned], [%u], [base 10], 
  [Integer], [%o], [Octal (base 8)], 
  [Integer], [%x], [Hexadécimal (lowercase)], 
  [Integer], [%X], [Hexadécimal (uppercase)], 
  [Floating-point number], [%f], [Fixed-point notation], 
  [Floating-point number], [%e], [Exponential notation (lowercase)], 
  [Floating-point number], [%E], [Exponential notation (uppercase)], 
  [Floating-point number], [%g], [Exponential notation (compact format, lowercase)], 
  [Floating-point number], [%G], [Exponential notation (compact format, uppercase)], 
  [Character], [%c], [Single character], 
  [String], [%s], [Character vector.], 
)
 Pour afficher un signe pourcent, utilisez deux signes pourcent (%%) dans la chaîne de format.

 Un signe pourcent placé seul en fin de chaîne de format est ignoré.


== Exemples

``````matlab

fileID = fopen([tempdir(), 'fprintf.txt'],'wt');
fprintf(fileID, 'an example of %s.', 'text');
fclose(fileID);

R = fileread([tempdir(), 'fprintf.txt'])
``````

``````matlab
fprintf(1, 'an value %g.', pi);
fprintf(2, "an value %g.", pi);
``````

Afficher du texte stylise avec des séquences d'échappement ANSI SGR

``````matlab
esc = char(27);
fprintf([esc, '[1;34mTexte bleu gras', esc, '[0m\n']);
``````

Afficher du texte truecolor avec des séquences d'échappement ANSI SGR

``````matlab
esc = char(27);
fprintf([esc, '[38;2;80;120;220mTexte truecolor', esc, '[0m\n']);
``````

How to use backspace

``````matlab
reverseStr = '';
for idx = 1 : 100
 percentDone = idx;
 msg = sprintf('Percent done: %3.1f', percentDone);
 fprintf([reverseStr, msg]);
 reverseStr = repmat(sprintf('\b'), 1, length(msg));
end

``````

Display a percent sign

``````matlab
fprintf(1, '%d%%.', 95)
``````

Gestion du pourcent final

``````matlab
fprintf(1, ' %d %', 10)
fprintf(1, ' %d %%', 10)
``````


== Voir aussi

#nlink(<stream_manager:fopen>)[fopen];, #nlink(<stream_manager:fclose>)[fclose];, #nlink(<stream_manager:fread>)[fread];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [Les séquences d'échappement ANSI SGR sont rendues pour la sortie écran.],
)

// Auteur: Allan CORNET
