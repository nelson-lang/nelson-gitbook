# webREST

Requête HTTP de bas niveau utilisée par webread, webwrite et websave.

## 📝 Syntaxe

- fullname = webREST(url, data, filename, params, options)
- [fullname, contentType] = webREST(url, data, filename, params, options)

## 📥 Argument d'entrée

- url - une chaîne : adresse du service web.
- data - une chaîne : corps de la requête, ou [] (vide) pour une requête sans corps.
- filename - une chaîne : fichier dans lequel le corps de la réponse est écrit.
- params - une structure scalaire : paramètres nom-valeur de la requête. Les valeurs des champs doivent être de type char, string, numérique ou logique, et non creuses.
- options - un objet weboptions : méthode de requête, délai d'attente, identifiants, en-têtes et réglages de certificat.

## 📤 Argument de sortie

- fullname - un vecteur de caractères : chemin absolu du fichier qui contient la réponse.
- contentType - un vecteur de caractères : en-tête Content-Type de la réponse, ou un char vide si le serveur n'en envoie pas.

## 📄 Description


<b>webREST</b> envoie une requête HTTP et enregistre le corps de la réponse dans <b>filename</b>. C'est la brique interne de <b>webread</b>, <b>webwrite</b> et <b>websave</b>, qui vérifient les arguments, choisissent le fichier et décodent la réponse. Les scripts devraient utiliser ces fonctions à la place. 

Lorsque <b>data</b> est vide, les champs de <b>params</b> sont ajoutés à <b>url</b> sous forme de chaîne de requête encodée. Lorsque <b>data</b> n'est pas vide, il est envoyé comme corps de la requête et <b>url</b> est utilisée telle quelle ; la valeur spéciale '\_\_WEBWRITE\_\_' envoie à la place les champs de <b>params</b> sous forme de corps encodé comme un formulaire. 

La propriété <b>RequestMethod</b> de <b>options</b> choisit la méthode HTTP : 'get', 'post', 'put', 'delete' ou 'patch'. Avec 'auto', une requête avec corps utilise POST et une requête sans corps utilise GET. La propriété <b>Timeout</b> de <b>options</b> limite le temps de connexion et la durée pendant laquelle le transfert peut rester bloqué, et non la durée du téléchargement complet. Lorsque la propriété <b>MediaType</b> de <b>options</b> vaut 'auto', la requête est envoyée avec le Content-Type 'application/x-www-form-urlencoded'. 

Un code d'erreur HTTP supprimé <b>filename</b> et provoque l'erreur <b>Nelson:webREST:httpError</b>. Une défaillance réseau provoque l'erreur <b>Nelson:webREST:curlError</b>.

## 💡 Exemple

Requête qui nécessite une connexion réseau.

```matlab
filename = [tempdir(), 'webREST_example.json'];
params = struct('name', 'Nelson');
[fullname, contentType] = webREST('https://httpbin.org/get', [], filename, params, weboptions())
fileread(fullname)
delete(fullname);
```


## 🔗 Voir aussi

[webread](../webtools/webread.md), [webwrite](../webtools/webwrite.md), [websave](../webtools/websave.md), [weboptions](../webtools/weboptions.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
