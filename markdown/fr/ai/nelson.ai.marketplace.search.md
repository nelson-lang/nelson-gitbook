# nelson.ai.marketplace.search

Recherche dans le catalogue de la marketplace de compétences.

## 📝 Syntaxe

- result = nelson.ai.marketplace.search()
- result = nelson.ai.marketplace.search(query)

## 📥 Argument d'entrée

- query - une chaîne de caractères : texte de filtre comparé au nom et à la description de chaque entrée. Lorsqu'elle est omise ou vide, tout le catalogue est retourné.

## 📤 Argument de sortie

- result - un tableau de structures, une entrée par paquet, avec les champs <b>name</b>, <b>description</b> et <b>url</b>.

## 📄 Description


<b>nelson.ai.marketplace.search</b> interroge le catalogue de compétences en ligne et retourne les paquets correspondants. 

Lorsque le catalogue ne peut pas être atteint, un résultat vide est retourné plutôt que de lever une erreur. 

Passez un <b>name</b> de paquet retourné à <b>nelson.ai.marketplace.install</b> pour l'installer.

## 💡 Exemples

Lister tout le catalogue.

```matlab

result = nelson.ai.marketplace.search()

```
Rechercher un sujet.

```matlab

result = nelson.ai.marketplace.search('plot')

```


## 🔗 Voir aussi

[nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md), [nelson.ai.marketplace.installed](../ai/nelson.ai.marketplace.installed.md), [nelson.ai.skills](../ai/nelson.ai.skills.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
