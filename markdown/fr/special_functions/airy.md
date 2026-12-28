# airy

Fonctions d'Airy.

## 📝 Syntaxe

- W = airy(Z)
- W = airy(K, Z)
- W = airy(K, Z, scale)

## 📥 Argument d'entrée

- K - 0 (défaut) pour Ai, 1 pour la dérivée de Ai, 2 pour Bi, 3 pour la dérivée de Bi.
- Z - argument : tableau réel ou complexe.
- scale - 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

## 📤 Argument de sortie

- W - fonction d'Airy ou sa dérivée.

## 📄 Description


<b>airy(K, Z)</b> calcule la fonction d'Airy Ai (K = 0), sa dérivée (K = 1), la fonction d'Airy Bi (K = 2) ou sa dérivée (K = 3) pour chaque élément de Z. <b>airy(Z)</b> retourne Ai(Z). Ai et Bi sont les solutions de l'équation d'Airy : 
$$\frac{d^2 w}{dz^2} - z w = 0$$
 

Avec scale = 1, Ai et sa dérivée sont multipliées par <b>exp(2/3 \* Z.^(3/2))</b>, Bi et sa dérivée par <b>exp(-abs(real(2/3 \* Z.^(3/2))))</b>. 

Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles. 

Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.

## 📚 Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

## 💡 Exemples



```matlab
W = airy([-5, 0, 1.5])
```


```matlab
W = airy(2, [-5, 0, 5])
```


```matlab
f = figure();
x = linspace(-10, 2.5, 500);
plot(x, airy(0, x), x, airy(2, x));
ylim([-0.6, 1.5]);
grid on;
legend('Ai', 'Bi');
xlabel('x');
```
<img src="airy.svg" align="middle"/>


## 🔗 Voir aussi

[besselk](../special_functions/besselk.md), [besseli](../special_functions/besseli.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
