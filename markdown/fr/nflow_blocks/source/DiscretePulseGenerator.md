# DiscretePulseGenerator


<p align="center">
<img src="DiscretePulseGenerator.svg" width="192"/>
</p>
Générateur d'impulsions : train d'impulsions périodique (Amplitude, Period, Width, StartTime, Offset).

## 📝 Syntaxe

- Type de bloc : DiscretePulseGenerator

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d'entrée (ce bloc n'en a pas).

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie déclaré.

## 📄 Description


Générateur d'impulsions : un train d'impulsions périodique. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Source | 
| Type | <code>DiscretePulseGenerator</code> | 
| Libellé | Pulse Generator | 

  

<b>Description</b> 

Un train d'impulsions périodique sans entrée. À partir de <code>StartTime</code>, la sortie vaut <code>Offset + Amplitude</code> pendant les premiers <code>Width</code> pour cent de chaque <code>Period</code>, et <code>Offset</code> sinon. Sans état (fonction pure du temps). 

Comme le bloc du standard de fait, <code>PulseType</code> choisit le mode. <code>'Time based'</code> (par défaut) : <code>Period</code> et <code>PhaseDelay</code> sont en secondes et <code>Width</code> est un pourcentage de la période ; les impulsions commencent à <code>StartTime + PhaseDelay</code> (<code>StartTime</code> est le nom historique NFlow du retard). Avec une <code>SampleTime</code> positive, le train est évalué au dernier instant d'échantillonnage et maintenu entre deux instants (0 ou -1 : continu ; inf : un seul échantillon). <code>'Sample based'</code> : <code>Period</code>, <code>Width</code> et <code>PhaseDelay</code> comptent des échantillons de l'horloge d'échantillonnage (un échantillon toutes les <code>SampleTime</code>, ou à chaque pas du modèle quand elle vaut 0 ou -1) : la sortie vaut <code>Offset + Amplitude</code> pour les indices d'échantillon k >= PhaseDelay tels que mod(k - PhaseDelay, Period) < Width. <code>StartTime</code> doit rester à 0 dans ce mode. 

<b>Ports</b> 

Ce bloc n'a pas de port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Côté | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Amplitude</code> | 1 | 
| <code>Period</code> | 1 | 
| <code>Width</code> | 50 | 
| <code>StartTime</code> | 0 | 
| <code>Offset</code> | 0 | 
| <code>PulseType</code> | 'Time based' | 
| <code>PhaseDelay</code> | 0 | 
| <code>SampleTime</code> | 0 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DiscretePulseGenerator | 
| Famille | Source | 
| Taille de rendu | 80 x 80 | 
| Phases | OUTPUT | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : évalue le train d'impulsions à l'instant courant (mode temps) ou à l'indice d'échantillon courant (mode échantillons). 
- Un PulseType autre que 'Time based' ou 'Sample based', ou un StartTime non nul avec 'Sample based', arrête l'exécution avec une erreur. 

<b>Équation ou règle</b> 
$$y(t) = \text{Offset} + \begin{cases} A & \bmod(t-t_0, T) < \frac{W}{100} T \\ 0 & \text{sinon} \end{cases}$$
 
$$y_k = \text{Offset} + \begin{cases} A & k \ge D \text{ et } \bmod(k-D, T) < W \\ 0 & \text{sinon} \end{cases}$$
 

<b>Capacités étendues</b> 

Génération de code : supportée pour C et Rust. 

<b>Sources d'implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/periodic.cpp`


## 💡 Exemple

Générer un train d'impulsions (amplitude 1, période 1, rapport cyclique 50%).

```matlab
d.blocks={ struct('id','p','type','DiscretePulseGenerator','inputs',0,'outputs',1,'params',struct('Amplitude',1,'Period',1,'Width',50,'StartTime',0,'Offset',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','p','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.05; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[SignalGenerator](../../nflow_blocks/source/SignalGenerator.md), [Step](../../nflow_blocks/source/Step.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | PulseType ('Sample based'), PhaseDelay et SampleTime. |

<!--
## 👤 Auteur

Allan CORNET
-->
