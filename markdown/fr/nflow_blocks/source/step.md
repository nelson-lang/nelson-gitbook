# Step


<p align="center">
<img src="Step.svg" width="192"/>
</p>
Passe d’une valeur initiale à une valeur finale à un instant donné.

## 📝 Syntaxe

- Type de bloc: Step

## 📤 Argument de sortie

- y - Before pour t < Time, After pour t >= Time.

## 📄 Description


Passe d’une valeur initiale à une valeur finale à un instant donné. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>Step</code> | 
| Libellé | Step | 

  

<b>Description</b> 

Le bloc produit Before jusqu’à l’instant de l’échelon Time, puis After. Avec les valeurs par défaut (Time 0, Before 0, After 1), c’est l’échelon unité. 

SampleTime 0 (ou -1) donne une sortie continue qui bascule exactement à Time : les solveurs à pas variable s’arrêtent sur cet instant. Un SampleTime positif donne une sortie échantillonnée : la valeur change au premier instant d’échantillonnage égal ou postérieur à Time et elle est maintenue entre deux échantillons. SampleTime inf donne une sortie constante, la valeur à l’instant de départ. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>Time</code> | 0 | Instant de l’échelon, en secondes. | 
| <code>Before</code> | 0 | Valeur initiale : la sortie pour t < Time. | 
| <code>After</code> | 1 | Valeur finale : la sortie pour t >= Time. | 
| <code>SampleTime</code> | 0 | 0 ou -1 : sortie continue ; positif : sortie échantillonnée ; inf : sortie constante. | 

 

<b>Algorithmes</b> 

- OUTPUT écrit Before ou After ; ZERO\_CROSSING signale l’instant de bascule aux solveurs à pas variable. 
- Avec un SampleTime Ts positif, le dernier instant d’échantillonnage vaut t0 + floor((t - t0)/Ts)\*Ts (t0 l’instant de départ) et la sortie vaut After dès que cet instant a atteint Time. 
- Time, Before et After sont réglables depuis un tableau de bord dans le code généré. 

<b>Équation ou règle</b> 
$$y(t) = \begin{cases} Before, & t < Time \\ After, & t \ge Time \end{cases}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/Step.cpp`



## 🔗 Voir aussi

[Ramp](../../nflow_blocks/source/Ramp.md), [impulse](../../nflow_blocks/source/impulse.md), [Constant](../../nflow_blocks/source/Constant.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | paramètres Before, After et SampleTime |

<!--
## 👤 Auteur

Allan CORNET
-->
