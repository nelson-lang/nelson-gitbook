# IdealTransformer


<p align="center">
<img src="IdealTransformer.svg" width="192"/>
</p>
Transformateur idéal : v1 = n v2, i2 = -n i1 (structurel, sans stockage d état).

## 📝 Syntaxe

- Type de bloc : IdealTransformer

## 📥 Argument d'entrée

- broches physiques - 4 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

## 📤 Argument de sortie

- ports de signal - 0 sortie(s) de signal (lectures de capteur).

## 📄 Description


Composant acausal (Électrique (acausal)). Transformateur idéal : v1 = n v2, i2 = -n i1 (structurel, sans stockage d état). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Électrique (acausal) | 
| Type | <code>IdealTransformer</code> | 
| Libellé | IdealTransformer | 
| Solveur | Abaisse vers <code>physicalIsland</code>. Solveur de référence <code>dae</code> (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_electrical/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m</code></summary>

```matlab
  c{end + 1} = entry('IdealTransformer', 'Electrical', 'electrical', 'physicalIsland', ...
    'transformer', {{'p1', 'a'}, {'n1', 'b'}, {'p2', 'c'}, {'n2', 'd'}}, ...
    {{'n', 'n', 1, '1'}}, '', '', ...
    'Ideal transformer: v1 = n v2, i2 = -n i1 (structural, no state storage).');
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
