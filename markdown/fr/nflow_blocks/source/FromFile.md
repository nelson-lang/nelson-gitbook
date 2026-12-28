# FromFile


<p align="center">
<img src="FromFile.svg" width="192"/>
</p>
Produit des valeurs depuis les tableaux préchargés times et values.

## 📝 Syntaxe

- Block type: FromFile

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Produit des valeurs depuis les tableaux préchargés times et values. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>FromFile</code> | 
| Libellé | File | 

  

<b>Description</b> 

Produit des valeurs depuis les tableaux préchargés times et values. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>FileName</code> |  | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>FileName</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | FromFile | 
| Famille | Blocs sources | 
| Taille graphique | 80 x 80 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT copie params.times et params.values numériques dans l état et remet l index a zéro. 
- OUTPUT retourne 0 si les données sont vides; sinon il avance jusqu au dernier temps non supérieur à t. 
- FileName est une métadonnée de configuration pour le chargement; le handler natif consomme les tableaux préchargés. 

<b>Équation ou règle</b> 
$$y = values_{index(t)}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/FromFile.cpp`



## 🔗 Voir aussi

[ToFile](../../nflow_blocks/sink/ToFile.md), [Constant](../../nflow_blocks/source/Constant.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
