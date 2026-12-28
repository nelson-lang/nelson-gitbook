#import "nelson_help.typ": *

= Encodage des caractères

Le module d'encodage des caractères fournit des outils pour convertir entre les représentations d'octets natives et les caractères Unicode.

 Il permet aux scripts de lire et manipuler du texte dans plusieurs encodages, sur différentes plateformes et locales.

 Le module inclut aussi la détection des jeux de caractères compatibles avec une entrée donnée.

== Functions

- #nlink(<characters_encoding:native2unicode>)[native2unicode]: Convertit la représentation d'octets en caractères unicode
- #nlink(<characters_encoding:nativecharset>)[nativecharset]: Trouve tous les jeux de caractères qui semblent cohérents avec l'entrée
- #nlink(<characters_encoding:unicode2native>)[unicode2native]: Convertit la représentation de caractères unicode en octets


#nested[
#pagebreak(weak: true)
#include "native2unicode.typ"
#pagebreak(weak: true)
#include "nativecharset.typ"
#pagebreak(weak: true)
#include "unicode2native.typ"
]
