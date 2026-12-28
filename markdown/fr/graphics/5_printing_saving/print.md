# print

Exporte une figure vers un fichier image ou document.

## 📝 Syntaxe

- print(filename)
- print(filename, formatoption)
- print(fig, filename)
- print(fig, filename, formatoption)
- print(fig, filename, formatoption, resolution)

## 📥 Argument d'entrée

- fig - Objet graphique figure. Si omis, la figure courante renvoyée par <b>gcf()</b> est utilisée.
- filename - Vecteur de caractères ou chaîne scalaire : nom du fichier de destination.
- formatoption - Vecteur de caractères ou chaîne scalaire : une option de périphérique <b>-d</b> (par exemple <b>'-dpng'</b>, <b>'-dpdf'</b>, <b>'-dsvg'</b>). Si omis, le format est déduit de l'extension du fichier.
- resolution - Vecteur de caractères ou chaîne scalaire : une option de résolution <b>-r</b> (par exemple <b>'-r300'</b>) : points par pouce de la sortie. 96 donne un pixel par pixel de figure, <b>'-r0'</b> la résolution de l'écran ; la valeur par défaut est 150.

## 📄 Description


<b>print</b> exporte une figure vers un fichier image ou document. C'est une enveloppe légère autour de <b>saveas</b> : l'option de périphérique <b>-d</b> sélectionne le format de sortie et la figure est exportée via le moteur de rendu partage bureau, web et sans affichage. 

Si aucune option <b>-d</b> n'est fournie, le format est déduit de l'extension du fichier, et PNG est utilisé lorsque le nom de fichier n'a pas d'extension. Une option de résolution <b>-r</b> fixe les points par pouce de la sortie : la figure est dessinée à cette résolution, sans rééchantillonnage. 

L'option de périphérique correspond au même registre de formats que <b>saveas</b> : 

| Option de périphérique | Format | Extension | 
| --- | --- | --- | 
| -dpng | Portable Network Graphics | .png | 
| -djpeg, -djpg | JPEG | .jpg | 
| -dtiff, -dtiffn, -dtif | TIFF | .tif | 
| -dbmp | Bitmap | .bmp | 
| -dgif | Graphics Interchange Format | .gif | 
| -dwebp | WebP | .webp | 
| -dsvg | Scalable Vector Graphics | .svg | 
| -dpdf | Portable Document Format | .pdf | 

 

<b>Arrière-plan :</b> comme pour <b>saveas</b>, tant que la propriété <b>InvertHardcopy</b> de la figure vaut <b>'on'</b> (valeur par défaut), l'arrière-plan exporte est blanc quelle que soit la couleur <b>Color</b> de la figure à l'écran.

## 💡 Exemples

Exporter la figure courante en PNG, PDF et SVG.

```matlab

f = figure('Visible', 'off');
plot(1:10, (1:10) .^ 2);
title('Donnees quadratiques');
print(f, [tempname(), '.png'], '-dpng');
print(f, [tempname(), '.pdf'], '-dpdf');
print(f, [tempname(), '.svg'], '-dsvg', '-r150');
close(f);

```
Déduire le format de l'extension du fichier.

```matlab

f = figure('Visible', 'off');
plot(1:5);
pngfile = [tempname(), '.png'];
print(pngfile);
assert(isfile(pngfile));
close(f);

```


## 🔗 Voir aussi

[saveas](../../graphics_io/saveas.md), [savefig](../../graphics/5_printing_saving/savefig.md), [gcf](../../graphics/2_graphics_objects/1_object_management/gcf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
