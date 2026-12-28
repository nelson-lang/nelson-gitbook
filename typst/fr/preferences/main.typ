#import "nelson_help.typ": *

= Préférences

Le module Préférences conserve des valeurs nommées d'une session Nelson à l'autre. Les valeurs sont rangées par groupes, enregistrées dans le fichier preferences.nh5 du répertoire des préférences (prefdir), et peuvent être lues, modifiées ou supprimées depuis n'importe quelle session. Le module fournit aussi une boîte de dialogue de préférence qui mémorise la réponse de l'utilisateur, et ouvre la fenêtre Préférences du bureau.

== Functions

- #nlink(<preferences:addpref>)[addpref]: Ajoute de nouvelles préférences persistantes.
- #nlink(<preferences:getpref>)[getpref]: Lit la valeur de préférences persistantes.
- #nlink(<preferences:ispref>)[ispref]: Teste l'existence d'un groupe de préférences ou de préférences.
- #nlink(<preferences:preferences>)[preferences]: Ouvre la boîte de dialogue Préférences.
- #nlink(<preferences:rmpref>)[rmpref]: Supprime un groupe de préférences ou des préférences.
- #nlink(<preferences:setpref>)[setpref]: Définit la valeur de préférences persistantes.
- #nlink(<preferences:uigetpref>)[uigetpref]: Pose une question dans une boîte de dialogue capable de mémoriser la réponse.
- #nlink(<preferences:uisetpref>)[uisetpref]: Réinitialise les réponses enregistrées par les boîtes de dialogue uigetpref.


#nested[
#pagebreak(weak: true)
#include "addpref.typ"
#pagebreak(weak: true)
#include "getpref.typ"
#pagebreak(weak: true)
#include "ispref.typ"
#pagebreak(weak: true)
#include "preferences.typ"
#pagebreak(weak: true)
#include "rmpref.typ"
#pagebreak(weak: true)
#include "setpref.typ"
#pagebreak(weak: true)
#include "uigetpref.typ"
#pagebreak(weak: true)
#include "uisetpref.typ"
]
