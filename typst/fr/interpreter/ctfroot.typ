#import "nelson_help.typ": *

= ctfroot <interpreter:ctfroot>

Racine de l'archive applicative extraite.

== Syntaxe

- #raw("directory = ctfroot()");

== Argument de sortie

/ directory: Chemin absolu, vecteur de caractères.

== Description

#strong[ctfroot]; retourne le dossier temporaire privé dans lequel le lanceur a extrait l'archive applicative. Le résultat reste disponible dans les callbacks graphiques et ne dépend pas d'une variable d'environnement modifiable.

 La fonction produit une erreur hors déploiement. Utiliser #strong[isdeployed]; pour choisir entre les chemins de développement et ceux de l'application. Le module compiler n'est pas requis à l'exécution.

 Le format actuel conserve les fichiers applicatifs sous #strong[roots\/N];, suivant les racines de recherche du manifeste. Aucun dossier base sur le nom de l'exécutable n'est ajouté. Pour une ressource située à cote d'une fonction, preferer #strong[fullfile(fileparts(mfilename('fullpath')), 'data.txt')];. Inclure explicitement les ressources calculées avec #strong[-a];.

 Ce dossier est supprimé après l'arrêt normal de l'application. Ne pas l'utiliser pour des résultats persistants.


== Fonction(s) utilisée(s)

isdeployed

== Exemple

``````matlab
if isdeployed()
  directory = ctfroot()
end
``````


// Auteur: Allan CORNET
