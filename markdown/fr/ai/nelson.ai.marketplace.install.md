# nelson.ai.marketplace.install

Installe un paquet de compétence de l'assistant.

## 📝 Syntaxe

- nelson.ai.marketplace.install(source)

## 📥 Argument d'entrée

- source - une chaîne de caractères : un fichier local <b>.nmz</b> ou <b>.zip</b>, ou le nom d'un paquet du catalogue, qui est alors téléchargé d'abord.

## 📄 Description


<b>nelson.ai.marketplace.install</b> installe un paquet de compétence de l'assistant dans le répertoire des compétences utilisateur, sous le répertoire des préférences. 

Un paquet <b>.nmz</b> est une archive zip qui contient un fichier <b>SKILL.md</b>. Lorsque <b>source</b> est un nom du catalogue, le paquet est téléchargé avec <b>nelson.ai.marketplace.search</b> avant d'être installé ; un nom inconnu lève une erreur. 

Un paquet déjà installé portant le même nom de base est remplacé. Après installation, la compétence apparaît dans <b>nelson.ai.skills</b> avec la source <b>user</b>.

## 💡 Exemples

Installer un paquet par nom de catalogue.

```matlab

nelson.ai.marketplace.install('nelson-plotting')

```
Installer un fichier de paquet local.

```matlab

nelson.ai.marketplace.install([tempdir(), '/my-skill.nmz'])

```


## 🔗 Voir aussi

[nelson.ai.marketplace.search](../ai/nelson.ai.marketplace.search.md), [nelson.ai.marketplace.installed](../ai/nelson.ai.marketplace.installed.md), [nelson.ai.marketplace.remove](../ai/nelson.ai.marketplace.remove.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
