# cordexch

Plan D-optimal avec une interface de type échange de coordonnées.

## 📝 Syntaxe

- dCE = cordexch(nfactors, nruns)
- [dCE, X] = cordexch(nfactors, nruns, modelspec)

## 📄 Description


<b>cordexch</b> fournit une interface compatible échange de coordonnées adossée a l'implémentation par échange de lignes.

## Fonction(s) utilisée(s)


    rowexch
    candgen
    candexch
    rng
  

## 💡 Exemple

Créer un plan linéaire de trois essais pour deux facteurs.

```matlab
rng(7);
[dCE, X] = cordexch(2, 3, 'linear', 'Display', 'off', 'AvoidDuplicates', true);
dCE
X
```
