#import "nelson_help.typ": *

= rand <random:rand>

Random Number.

== Syntax

- #raw("M = rand");
- #raw("M = rand(n)");
- #raw("M = rand(x1, x2, ... , xN)");
- #raw("M = rand(sz)");
- #raw("M = rand(x1, x2, ... , xN, classname)");
- #raw("M = rand(x1, x2, ... , xN, 'like', var)");

== Input argument

/ n: a variable: n-by-n matrix will be generated.
/ x1, x2, ... , xN: x1-by-...-by-xN values
/ classname: a string: 'single' or 'double'
/ var: a variable: single or double

== Output argument

/ M: a matrix of random numbers.

== Description

#strong[rand]; returns a matrix with random elements uniformly distributed on the interval \[0, 1\].

 seed can be modified using #strong[rng];.

 The Mersenne Twister designers consider 5489 as default seed. Nelson uses it as default seed (0).

 rand('state', k), rand('seed', k) and rand('twister', k) are accepted for older code. Each option selects a different generator, with its own number sequence. s \= rand('state') returns the state of this generator without selecting it, and rand('state', s) restores it. The other options work in the same way.

 Once one of these syntaxes, or that of randn, is used, rand and randn have separate states: setting or using one leaves the other unchanged. randi and randperm use the state of rand. s \= rng and rng(s) save and restore both states. rng('default') or rng(seed, generator) returns to the generator shared by all these functions, and rng(seed) fails until then. Use rng in new code.


== Bibliography

M. Matsumoto and T. Nishimura, Mersenne Twister: A 623-dimensionally equidistributed uniform pseudorandom number generator, ACM Trans. on Modeling and Computer Simulation Vol. 8, No. 1, pp. 3–30, January 1998

== Examples

``````matlab
rng('default');
rand
rng('default');
rand

``````

``````matlab
rng('default');
rand(6)

``````

``````matlab
rng('default');
rand(3, 2, 3)

``````

``````matlab
rng('default');
rand(3, 2, 'single')

``````

``````matlab
rng('default');
v = single([3, 3]);
rand(3, 2, 'like', v)

``````


== See also

#nlink(<random:rng>)[rng];, #nlink(<random:randn>)[randn];, #nlink(<constructors_functions:eye>)[eye];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET
