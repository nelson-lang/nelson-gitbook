# IdealSwitch


<p align="center">
<img src="IdealSwitch.svg" width="192"/>
</p>
Interrupteur idéal : commande > 0.5 -> court-circuit fermé, sinon ouvert (i = 0).

## 📝 Syntaxe

- Type de bloc : IdealSwitch

## 📥 Argument d'entrée

- broches physiques - 2 broche(s) physique(s) non orientée(s) ; 1 entrée(s) de signal.

## 📤 Argument de sortie

- ports de signal - 0 sortie(s) de signal (lectures de capteur).

## 📄 Description


Composant acausal (Électrique (acausal)). Interrupteur idéal : commande > 0.5 -> court-circuit fermé, sinon ouvert (i = 0). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Électrique (acausal) | 
| Type | <code>IdealSwitch</code> | 
| Libellé | IdealSwitch | 
| Solveur | Abaisse vers <code>physicalIsland</code>. Solveur de référence <code>dae</code> (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_electrical/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m</code></summary>

```matlab
  c{end + 1} = entry('IdealSwitch', 'Electrical', 'electrical', 'physicalIsland', ...
    'switch', {{'p', 'a'}, {'n', 'b'}}, {}, 'control', '', ...
    'Ideal switch: control > 0.5 -> closed short, else open (i = 0).');
```

</details>



## 🔗 Voir aussi

[Ground](../../nflow_blocks/acausal_electrical/Ground.md), [Resistor](../../nflow_blocks/acausal_electrical/Resistor.md), [HeatingResistor](../../nflow_blocks/acausal_electrical/HeatingResistor.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
