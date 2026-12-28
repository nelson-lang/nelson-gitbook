# RateLimiter


<p align="center">
<img src="RateLimiter.svg" width="192"/>
</p>
Limite les vitesses de montée et de descente du signal.

## 📝 Syntaxe

- Block type: RateLimiter

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Limite les vitesses de montée et de descente du signal. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>RateLimiter</code> | 
| Libellé | Rate Lim. | 

  

<b>Description</b> 

Limite les vitesses de montée et de descente du signal. 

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
| <code>RisingSlewLimit</code> | 1 | 
| <code>FallingSlewLimit</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>RisingSlewLimit</code> 
- <code>FallingSlewLimit</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | RateLimiter | 
| Famille | Blocs non linéaires | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT met la sortie mémorisée a 0. 
- OUTPUT émet la valeur mémorisée. UPDATE borne l entrée entre previous - FallingSlewLimit\*dt et previous + RisingSlewLimit\*dt. 
- RisingSlewLimit et FallingSlewLimit sont contraints a des valeurs positives ou nulles. 

<b>Équation ou règle</b> 
$$y = \operatorname{clamp}(u,\,y_{prev} - FallingSlewLimit\,dt,\,y_{prev} + RisingSlewLimit\,dt)$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/RateLimiter.cpp`



## 🔗 Voir aussi

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [Quantizer](../../nflow_blocks/nonlinear/Quantizer.md), [TransportDelay](../../nflow_blocks/continuous/TransportDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
