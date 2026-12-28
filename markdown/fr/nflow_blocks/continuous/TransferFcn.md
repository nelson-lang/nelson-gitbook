# TransferFcn


<p align="center">
<img src="TransferFcn.svg" width="192"/>
</p>
Implémente une approximation de fonction de transfert continue.

## 📝 Syntaxe

- Block type: TransferFcn

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Implémente une approximation de fonction de transfert continue. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>TransferFcn</code> | 
| Libellé | Transfer Fn | 

  

<b>Description</b> 

Implémente une approximation de fonction de transfert continue. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=85, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Numerator</code> | [1] | 
| <code>Denominator</code> | [1 1] | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Numerator</code> 
- <code>Denominator</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | TransferFcn | 
| Famille | Blocs continus | 
| Taille graphique | 85 x 80 | 
| Phases | INIT, OUTPUT, ALGEBRAIC, UPDATE | 
| Traversée directe | oui | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT normalise les coefficients et efface les historiques. 
- OUTPUT émet la sortie directe/mémorisée; ALGEBRAIC est present pour la résolution avec transmission directe. 
- UPDATE avance les historiques internes avec l entrée et dt. 

<b>Équation ou règle</b> 
$$y \approx \frac{Numerator(s)}{Denominator(s)}\,u$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/TransferFcn.cpp`



## 🔗 Voir aussi

[StateSpace](../../nflow_blocks/continuous/StateSpace.md), [Integrator](../../nflow_blocks/continuous/Integrator.md), [DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md), [lpf](../../nflow_blocks/continuous/lpf.md), [hpf](../../nflow_blocks/continuous/hpf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
