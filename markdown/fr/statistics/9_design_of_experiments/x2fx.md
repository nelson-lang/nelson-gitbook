# x2fx

Convertir des facteurs en matrice de plan.

## 📝 Syntaxe

- D = x2fx(X, modelspec)

## 📄 Description


<b>x2fx</b> crée une matrice de plan avec une colonne constante et les termes demandes par la spécification du modèle.

## Fonction(s) utilisée(s)


    candgen
    rowexch
    cordexch
  

## 💡 Exemples

Créer des matrices de modèle courantes depuis des réglages de facteurs.

```matlab
X = [1 2; 3 4];
Dlinear = x2fx(X, 'linear')
Dquadratic = x2fx(X, 'quadratic')
```
Utiliser une matrice de spécification de modèle explicite.

```matlab
X = [1 2; 3 4];
modelspec = [1 0; 0 2; 1 1];
D = x2fx(X, modelspec)
```
