# nelson.ai.attachImage

Attache une image aux options IA pour un modèle de vision.

## 📝 Syntaxe

- options = nelson.ai.attachImage(options, imagePath)

## 📥 Argument d'entrée

- options - une structure d'options IA, telle que retournée par <b>nelson.ai.options</b>.
- imagePath - une chaîne de caractères : le chemin d'un fichier image sur le disque.

## 📤 Argument de sortie

- options - les mêmes options avec l'image ajoutée à leur champ <b>Images</b>.

## 📄 Description


<b>nelson.ai.attachImage</b> lit un fichier image, l'encode en base64 et l'ajoute au champ <b>Images</b> des options, afin qu'un modèle capable de vision reçoive l'image en même temps que la requête passée à <b>nelson.ai.ask</b>. 

Le champ <b>Images</b> est un tableau de cellules de chaînes base64. Appeler <b>nelson.ai.attachImage</b> plusieurs fois attache plusieurs images. 

Lorsque le fichier n'existe pas ou ne peut pas être lu, les options sont retournées inchangées.

## 💡 Exemple

Attacher une image et demander à un modèle de vision de la décrire.

```matlab

opts = nelson.ai.options('Provider', 'ollama', 'Model', 'llava:latest');
opts = nelson.ai.attachImage(opts, [nelsonroot(), '/resources/fruits.png']);
answer = nelson.ai.ask('Describe this image.', opts)

```


## 🔗 Voir aussi

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.options](../ai/nelson.ai.options.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
