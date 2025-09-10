## 1
### (a)
note: the maximum searching number is set to be 3 times of the length of the list.

### (b)
i. inf

ii. n

iii. n / (number of that index)

## 2
### (b)
i. average: n, worst: n

i. average: n / 2, worst: n

i. average: n / (number of that index + 1), worst: n - (number of that index - 1)

## 3
### (b)
i. average: n, worst: n

i. average: n / 2, worst: n

i. average: n / (number of that index + 1), worst: n - (number of that index - 1)

## 4
Linear search seem to be the best. The permuting step in the scramble search doesn't change anything because we have no prior knowledge of the list, and linear search saves that permuting step. It should be faster.

## 5
### (a)
The `compare.ml` is my script for comparison. It's compiled with:

`ocamlopt -o compare LinearSearch.cmx ScrambleSearch.cmx unix.cmxa compare.ml`

For random number generated under 1000000, the output is:

`Average time for linear search: 0.003291 seconds.`

`Average time for scramble search: 0.046383 seconds.`

which proves that linear search is faster. Random search is not tested because the time will be too large. (On a smaller test case, while the other two takes 0.004 seconds, random takes 17.)

For random number generated under 100, the output is:

`Average time for random search: 0.071361 seconds.`

`Average time for linear search: 0.000001 seconds.`

`Average time for scramble search: 0.042046 seconds.`

### (b)
Although all having a complexity of O(n), the scramble doesn't help in the search stage, so it cannot save any time.
For random search, although the compare number expectation is greatly reduced, it is still the slowest. Maybe, considering the huge gap between linear and scramble search, it's because random generating in Ocaml is too slow.
