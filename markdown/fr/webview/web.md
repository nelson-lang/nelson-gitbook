# web

Ouvre une page web, un fichier local ou du texte HTML.

## 📝 Syntaxe

- web()
- web(url)
- web(url, option1, ..., optionN)
- stat = web(...)
- [stat, h, url] = web(...)

## 📥 Argument d'entrée

- url - chaîne : adresse web, chemin local, URL file ou URL text.
- option - une valeur parmi '-browser', '-new', '-noaddressbox' ou '-notoolbar'.

## 📤 Argument de sortie

- stat - 0 en cas de succès, valeur non nulle sinon.
- h - handle du visualiseur HTML, ou vide lorsque le navigateur système est utilisé.
- url - entrée courante du visualiseur HTML, ou chaîne vide lorsque le navigateur système est utilisé.

## 📄 Description


<b>web</b> ouvre les adresses externes dans le navigateur système et ouvre le contenu HTML local ou inline dans le visualiseur HTML Nelson.

## 💡 Exemple

Afficher du texte HTML inline.

```matlab
[stat, h] = web('text://<html><body><h1>Hello</h1></body></html>');
```


## 🔗 Voir aussi

[nelson.htmlviewer.htmlviewer](../webview/nelson_htmlviewer_htmlviewer.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
