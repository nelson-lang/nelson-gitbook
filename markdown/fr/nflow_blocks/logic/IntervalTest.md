# IntervalTest


<p align="center">
<img src="IntervalTest.svg" width="72"/>
</p>
Sort 1 quand l entrée est dans [LowerLimit, UpperLimit], sinon 0.

## 📝 Syntaxe

- Type de bloc : IntervalTest

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort 1 quand l entrée est dans [LowerLimit, UpperLimit], sinon 0. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>IntervalTest</code> | 
| Libellé | Interval Test | 

  

<b>Description</b> 

Teste si l'entrée <code>u</code> se trouve dans un intervalle statique. Les bornes <code>LowerLimit</code> et <code>UpperLimit</code> sont des paramètres ; <code>IntervalClosedLeft</code> et <code>IntervalClosedRight</code> choisissent si chaque borne est incluse (<code>>=</code>/<code><=</code>) ou exclue (<code>></code>/<code><</code>). Le test est appliqué élément par élément sur une entrée vectorielle. 

Retour algébrique pur (sans état) : la sortie ne dépend que de l'entrée courante. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=100, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>LowerLimit</code> | 0 | 
| <code>UpperLimit</code> | 1 | 
| <code>IntervalClosedLeft</code> | 1 | 
| <code>IntervalClosedRight</code> | 1 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | IntervalTest | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 100 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = (u >= LowerLimit) && (u <= UpperLimit) ? 1 : 0, avec comparaisons strictes si la borne est ouverte. 

<b>Équation ou règle</b> 
$$y = \begin{cases} 1 & \text{lo} \le u \le \text{up} \\ 0 & \text{otherwise} \end{cases}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/IntervalTest.cpp`


## 💡 Exemple

Tester une constante contre [0, 1] et afficher le résultat.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',0.5)), struct('id','it','type','IntervalTest','inputs',1,'outputs',1,'params',struct('LowerLimit',0,'UpperLimit',1)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','it','fromIndex',0,'toIndex',0), struct('from','it','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[IntervalTestDynamic](../../nflow_blocks/logic/IntervalTestDynamic.md), [CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
