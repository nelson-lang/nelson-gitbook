# UniformRandomNumber


<p align="center">
<img src="UniformRandomNumber.svg" width="192"/>
</p>
Génère un bruit pseudo-aléatoire déterministe.

## 📝 Syntaxe

- Block type: UniformRandomNumber

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Génère un bruit pseudo-aléatoire déterministe. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>UniformRandomNumber</code> | 
| Libellé | Noise | 

  

<b>Description</b> 

Génère un bruit pseudo-aléatoire déterministe. 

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
| <code>Amplitude</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Amplitude</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | UniformRandomNumber | 
| Famille | Blocs sources | 
| Taille graphique | 80 x 80 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT sans entrée. 
- Met à jour rngState avec un générateur congruentiel linéaire et le projette approximativement dans [-Amplitude, Amplitude]. 
- rngState vaut initialement 1. 

<b>Équation ou règle</b> 
$$y = Amplitude\left(\frac{2\,rng}{4294967295} - 1\right)$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/UniformRandomNumber.cpp`



## 🔗 Voir aussi

[Sin](../../nflow_blocks/source/Sin.md), [chirp](../../nflow_blocks/source/chirp.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
