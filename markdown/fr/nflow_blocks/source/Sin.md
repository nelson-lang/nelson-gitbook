# Sin


<p align="center">
<img src="Sin.svg" width="192"/>
</p>
Génère un signal sinusoidal.

## 📝 Syntaxe

- Block type: Sin

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Génère un signal sinusoidal. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>Sin</code> | 
| Libellé | Sine | 

  

<b>Description</b> 

Source sinusoïdale définie par une amplitude, une fréquence et une phase. Frequency est une pulsation en rad/s et Phase est en rad : une onde de f Hz prend Frequency = 2\*pi\*f. 

Comme le bloc du standard de fait, SineType 'Time based' (par défaut) donne Amplitude\*sin(Frequency\*t + Phase) + Bias ; avec une SampleTime positive, t est le dernier instant d'échantillonnage et la sortie est maintenue entre deux instants. SineType 'Sample based' donne Amplitude\*sin(2\*pi\*(k + Offset)/Samples) + Bias, où k est l'indice de l'instant d'échantillonnage (un échantillon toutes les SampleTime, ou à chaque pas du modèle quand SampleTime vaut 0 ou -1). Le bloc n'a pas d'état : l'horloge d'échantillonnage est calculée à partir du temps, si bien qu'un sinus échantillonné garde sa période dans un sous-système. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>Amplitude</code> | 1 | Amplitude crête de l'onde. | 
| <code>Frequency</code> | 1 | Pulsation, en rad/s. | 
| <code>Phase</code> | 0 | Phase à t = 0, en rad. | 
| <code>Bias</code> | 0 | Valeur ajoutée à la sortie. | 
| <code>SineType</code> | 'Time based' | 'Time based' : le sinus du temps ; 'Sample based' : le sinus de l'indice d'échantillon. | 
| <code>Samples</code> | 10 | Sample based : nombre d'échantillons par période. | 
| <code>Offset</code> | 0 | Sample based : décalage de l'indice d'échantillon, en échantillons. | 
| <code>SampleTime</code> | 0 | Time based : 0 (ou -1) continu, une période positive échantillonne l'onde et la maintient, inf l'échantillonne une fois. Sample based : la période des échantillons (0 ou -1 : le pas du modèle). | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Amplitude</code> 
- <code>Frequency</code> 
- <code>Phase</code> 
- <code>Bias</code> 
- <code>SineType</code> 
- <code>Samples</code> 
- <code>Offset</code> 
- <code>SampleTime</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Sin | 
| Famille | Blocs sources | 
| Taille graphique | 80 x 80 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT sans entrée. 
- Utilise Amplitude, Frequency (rad/s), Phase (rad), Bias et le temps de simulation, ou l'indice d'échantillon en mode échantillons. 
- Un SineType autre que 'Time based' ou 'Sample based', ou un Samples non positif, arrête l'exécution avec une erreur. 

<b>Équation ou règle</b> 
$$y = Amplitude\,\sin(Frequency\,t + Phase) + Bias$$
 
$$y_k = Amplitude\,\sin\left(2\pi\,\frac{k + Offset}{Samples}\right) + Bias$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/Sin.cpp`



## 🔗 Voir aussi

[chirp](../../nflow_blocks/source/chirp.md), [UniformRandomNumber](../../nflow_blocks/source/UniformRandomNumber.md), [Clock](../../nflow_blocks/source/Clock.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Frequency en rad/s (nflow-3). |
| 2.0.0   | Bias, SineType ('Sample based' : Samples, Offset) et SampleTime. |

<!--
## 👤 Auteur

Allan CORNET
-->
