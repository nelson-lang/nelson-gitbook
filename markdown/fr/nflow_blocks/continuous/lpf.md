# lpf


<p align="center">
<img src="lpf.svg" width="192"/>
</p>
Applique un filtre passe-bas du premier ordre.

## 📝 Syntaxe

- Block type: lpf

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Applique un filtre passe-bas du premier ordre. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>lpf</code> | 
| Libellé | LPF | 

  

<b>Description</b> 

Applique un filtre passe-bas du premier ordre. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Cutoff</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Cutoff</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | lpf | 
| Famille | Blocs continus | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface la sortie mémorisée. 
- OUTPUT émet la sortie mémorisée. UPDATE applique la mise à jour passe-bas discrète. 
- Si Cutoff n est pas positif, la sortie suit l entrée. 

<b>Équation ou règle</b> 
$$y_k = y_{k-1} + \alpha\,(u_k - y_{k-1})$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/lpf.cpp`



## 🔗 Voir aussi

[hpf](../../nflow_blocks/continuous/hpf.md), [TransferFcn](../../nflow_blocks/continuous/TransferFcn.md), [Derivative](../../nflow_blocks/continuous/Derivative.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
