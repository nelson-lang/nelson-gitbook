# randsample

Échantillon aléatoire depuis une population.

## 📝 Syntaxe

- y = randsample(n, k)
- y = randsample(population, k)
- y = randsample(..., replacement)
- y = randsample(population, k, true, w)

## 📄 Description


<b>randsample</b> tire des valeurs avec le générateur aléatoire de Nelson. Le tirage pondère est pris en charge avec remise.

## Fonction(s) utilisée(s)


    rng
    bootstrp
  

## 💡 Exemples

Tirer un échantillon reproductible sans remise.

```matlab
rng(10);
y = randsample(10, 4)
```
Tirer un échantillon pondère avec remise.

```matlab
population = [10 20 30];
w = [0 0 1];
y = randsample(population, 5, true, w)
```
