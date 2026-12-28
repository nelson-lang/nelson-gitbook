# dltarget

Retourne l'architecture ciblée par les outils de liaison dynamique.

## 📝 Syntaxe

- arch = dltarget()

## 📤 Argument de sortie

- arch - une chaîne : l'architecture en cours d'exécution (voir computer('arch')), ou 'wasm32' pour une compilation croisée.

## 📄 Description


<b>dltarget()</b> retourne l'architecture pour laquelle <b>dlgeneratemake</b>, <b>dlmake</b> et <b>getdynlibext</b> construisent. 

Par défaut, il s'agit de l'architecture en cours d'exécution. Lorsque la variable d'environnement <b>NELSON\_DL\_TARGET</b> vaut <b>wasm32</b>, les outils de liaison dynamique décrivent un module secondaire Emscripten pour le moteur WebAssembly au lieu d'une bibliothèque native : <b>dlgeneratemake</b> génère un projet CMake qui inclut les paramètres de compilation et d'édition de liens partagés du moteur (<b>NELSON\_WASM\_BUILD\_DIR/generated/wasm-runtime/side-module.cmake</b>, par défaut <b>temp/build-wasm</b>), <b>dlmake</b> le configure avec la chaîne d'outils Emscripten trouvée via <b>EMSDK</b>, et <b>getdynlibext</b> retourne <b>.so</b> quel que soit le système hôte. Un script de construction de toolbox basé sur ces fonctions n'a donc besoin d'aucune modification pour être empaqueté pour le navigateur avec <b>nmm('pack', ..., '-target', 'wasm32')</b>.

## 💡 Exemple



```matlab
dltarget()
setenv('NELSON_DL_TARGET', 'wasm32');
dltarget()
getdynlibext()
setenv('NELSON_DL_TARGET', '');
```


## 🔗 Voir aussi

[dlgeneratemake](../dynamic_link/dlgeneratemake.md), [dlmake](../dynamic_link/dlmake.md), [getdynlibext](../dynamic_link/getdynlibext.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
