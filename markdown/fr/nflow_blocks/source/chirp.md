# chirp


<p align="center">
<img src="chirp.svg" width="72"/>
</p>
Génère un chirp sinusoidal de f1 a f2.

## 📝 Syntaxe

- Block type: chirp

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Génère un chirp sinusoidal de f1 a f2. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>chirp</code> | 
| Libellé | Chirp | 

  

<b>Description</b> 

Génère un chirp sinusoidal de f1 a f2. 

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
| <code>f1</code> | 1 | 
| <code>f2</code> | 10 | 
| <code>T</code> | 10 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Amplitude</code> 
- <code>f1</code> 
- <code>f2</code> 
- <code>T</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | chirp | 
| Famille | Blocs sources | 
| Taille graphique | 80 x 80 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT sans entrée. 
- Le runtime natif dérive k depuis f1, f2 et max(T, 0.001). 
- k n'est pas un paramètre : le handler natif calcule la vitesse de balayage k = (f2 - f1) / T. 

<b>Équation ou règle</b> 
$$y = Amplitude\,\sin\left(2\pi\left(f_1 t + \frac{1}{2} k t^2\right)\right)$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/chirp.cpp`



## 🔗 Voir aussi

[Sin](../../nflow_blocks/source/Sin.md), [UniformRandomNumber](../../nflow_blocks/source/UniformRandomNumber.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
