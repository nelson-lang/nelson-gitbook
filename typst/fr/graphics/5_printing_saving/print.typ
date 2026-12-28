#import "../nelson_help.typ": *

= print <graphics:5_printing_saving.print>

Exporte une figure vers un fichier image ou document.

== Syntaxe

- #raw("print(filename)");
- #raw("print(filename, formatoption)");
- #raw("print(fig, filename)");
- #raw("print(fig, filename, formatoption)");
- #raw("print(fig, filename, formatoption, resolution)");

== Argument d'entrée

/ fig: Objet graphique figure. Si omis, la figure courante renvoyée par #strong[gcf()]; est utilisée.
/ filename: Vecteur de caractères ou chaîne scalaire : nom du fichier de destination.
/ formatoption: Vecteur de caractères ou chaîne scalaire : une option de périphérique #strong[-d]; (par exemple #strong['-dpng'];, #strong['-dpdf'];, #strong['-dsvg'];). Si omis, le format est déduit de l'extension du fichier.
/ resolution: Vecteur de caractères ou chaîne scalaire : une option de résolution #strong[-r]; (par exemple #strong['-r300'];) : points par pouce de la sortie. 96 donne un pixel par pixel de figure, #strong['-r0']; la résolution de l'écran ; la valeur par défaut est 150.

== Description

#strong[print]; exporte une figure vers un fichier image ou document. C'est une enveloppe légère autour de #strong[saveas]; : l'option de périphérique #strong[-d]; sélectionne le format de sortie et la figure est exportée via le moteur de rendu partage bureau, web et sans affichage.

 Si aucune option #strong[-d]; n'est fournie, le format est déduit de l'extension du fichier, et PNG est utilisé lorsque le nom de fichier n'a pas d'extension. Une option de résolution #strong[-r]; fixe les points par pouce de la sortie : la figure est dessinée à cette résolution, sans rééchantillonnage.

 L'option de périphérique correspond au même registre de formats que #strong[saveas]; :

 

#table(
  columns: 3,
  [Option de périphérique], [Format], [Extension], 
  [-dpng], [Portable Network Graphics], [.png], 
  [-djpeg, -djpg], [JPEG], [.jpg], 
  [-dtiff, -dtiffn, -dtif], [TIFF], [.tif], 
  [-dbmp], [Bitmap], [.bmp], 
  [-dgif], [Graphics Interchange Format], [.gif], 
  [-dwebp], [WebP], [.webp], 
  [-dsvg], [Scalable Vector Graphics], [.svg], 
  [-dpdf], [Portable Document Format], [.pdf], 
)
 #strong[Arrière-plan :]; comme pour #strong[saveas];, tant que la propriété #strong[InvertHardcopy]; de la figure vaut #strong['on']; (valeur par défaut), l'arrière-plan exporte est blanc quelle que soit la couleur #strong[Color]; de la figure à l'écran.


== Exemples

Exporter la figure courante en PNG, PDF et SVG.

``````matlab

f = figure('Visible', 'off');
plot(1:10, (1:10) .^ 2);
title('Donnees quadratiques');
print(f, [tempname(), '.png'], '-dpng');
print(f, [tempname(), '.pdf'], '-dpdf');
print(f, [tempname(), '.svg'], '-dsvg', '-r150');
close(f);

``````

Déduire le format de l'extension du fichier.

``````matlab

f = figure('Visible', 'off');
plot(1:5);
pngfile = [tempname(), '.png'];
print(pngfile);
assert(isfile(pngfile));
close(f);

``````


== Voir aussi

#nlink(<graphics_io:saveas>)[saveas];, #nlink(<graphics:5_printing_saving.savefig>)[savefig];, #nlink(<graphics:2_graphics_objects.1_object_management.gcf>)[gcf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
