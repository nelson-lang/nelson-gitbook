#import "nelson_help.typ": *

= webREST <webtools:webREST>

Requête HTTP de bas niveau utilisée par webread, webwrite et websave.

== Syntaxe

- #raw("fullname = webREST(url, data, filename, params, options)");
- #raw("[fullname, contentType] = webREST(url, data, filename, params, options)");

== Argument d'entrée

/ url: une chaîne : adresse du service web.
/ data: une chaîne : corps de la requête, ou \[\] (vide) pour une requête sans corps.
/ filename: une chaîne : fichier dans lequel le corps de la réponse est écrit.
/ params: une structure scalaire : paramètres nom-valeur de la requête. Les valeurs des champs doivent être de type char, string, numérique ou logique, et non creuses.
/ options: un objet weboptions : méthode de requête, délai d'attente, identifiants, en-têtes et réglages de certificat.

== Argument de sortie

/ fullname: un vecteur de caractères : chemin absolu du fichier qui contient la réponse.
/ contentType: un vecteur de caractères : en-tête Content-Type de la réponse, ou un char vide si le serveur n'en envoie pas.

== Description

#strong[webREST]; envoie une requête HTTP et enregistre le corps de la réponse dans #strong[filename];. C'est la brique interne de #strong[webread];, #strong[webwrite]; et #strong[websave];, qui vérifient les arguments, choisissent le fichier et décodent la réponse. Les scripts devraient utiliser ces fonctions à la place.

 Lorsque #strong[data]; est vide, les champs de #strong[params]; sont ajoutés à #strong[url]; sous forme de chaîne de requête encodée. Lorsque #strong[data]; n'est pas vide, il est envoyé comme corps de la requête et #strong[url]; est utilisée telle quelle ; la valeur spéciale '\_\_WEBWRITE\_\_' envoie à la place les champs de #strong[params]; sous forme de corps encodé comme un formulaire.

 La propriété #strong[RequestMethod]; de #strong[options]; choisit la méthode HTTP : 'get', 'post', 'put', 'delete' ou 'patch'. Avec 'auto', une requête avec corps utilise POST et une requête sans corps utilise GET. La propriété #strong[Timeout]; de #strong[options]; limite le temps de connexion et la durée pendant laquelle le transfert peut rester bloqué, et non la durée du téléchargement complet. Lorsque la propriété #strong[MediaType]; de #strong[options]; vaut 'auto', la requête est envoyée avec le Content-Type 'application\/x-www-form-urlencoded'.

 Un code d'erreur HTTP supprimé #strong[filename]; et provoque l'erreur #strong[Nelson:webREST:httpError];. Une défaillance réseau provoque l'erreur #strong[Nelson:webREST:curlError];.


== Exemple

Requête qui nécessite une connexion réseau.

``````matlab
filename = [tempdir(), 'webREST_example.json'];
params = struct('name', 'Nelson');
[fullname, contentType] = webREST('https://httpbin.org/get', [], filename, params, weboptions())
fileread(fullname)
delete(fullname);
``````


== Voir aussi

#nlink(<webtools:webread>)[webread];, #nlink(<webtools:webwrite>)[webwrite];, #nlink(<webtools:websave>)[websave];, #nlink(<webtools:weboptions>)[weboptions];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
