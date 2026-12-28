# nelson.ai.marketplace.remove

Supprime un paquet de compétence installé de l'assistant.

## 📝 Syntaxe

- nelson.ai.marketplace.remove(name)

## 📥 Argument d'entrée

- name - une chaîne de caractères : le nom d'un paquet installé, tel que listé par <b>nelson.ai.marketplace.installed</b>.

## 📄 Description


<b>nelson.ai.marketplace.remove</b> supprime un paquet de compétence installé de l'assistant du répertoire des compétences utilisateur. 

Lorsqu'aucun paquet de ce nom n'est installé, une erreur est levée.

## 💡 Exemple

Supprimer un paquet installé.

```matlab

nelson.ai.marketplace.remove('nelson-plotting')

```


## 🔗 Voir aussi

[nelson.ai.marketplace.installed](../ai/nelson.ai.marketplace.installed.md), [nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
