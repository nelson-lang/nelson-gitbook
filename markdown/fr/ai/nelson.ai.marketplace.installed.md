# nelson.ai.marketplace.installed

Liste les paquets de compétence installés de l'assistant.

## 📝 Syntaxe

- result = nelson.ai.marketplace.installed()

## 📤 Argument de sortie

- result - un tableau de structures, une entrée par paquet installé, avec les champs <b>name</b> et <b>path</b>.

## 📄 Description


<b>nelson.ai.marketplace.installed</b> liste les paquets de compétence de l'assistant installés dans le répertoire des compétences utilisateur, sous le répertoire des préférences. 

Chaque entrée donne le <b>name</b> du paquet et le <b>path</b> de son dossier installé. Utilisez <b>nelson.ai.marketplace.remove</b> pour en désinstaller un par son nom.

## 💡 Exemple

Lister les paquets installés.

```matlab

result = nelson.ai.marketplace.installed()

```


## 🔗 Voir aussi

[nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md), [nelson.ai.marketplace.remove](../ai/nelson.ai.marketplace.remove.md), [nelson.ai.marketplace.search](../ai/nelson.ai.marketplace.search.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
