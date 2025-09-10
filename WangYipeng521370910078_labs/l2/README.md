### Yipeng Wang 521370910078
### Quick-sort in Ocaml
The function `qsort` is defined recursively, that matches a list to :
1. non-empty: take out first element as pivot, and for the other elements, use `List.partition` to divide into two lists `smaller` and `larger`. The result is `qsort(smaller) + pivot + qsort(larger)`.
2. empty: return `[]`.
   
#### Complexity: 
`List.partition` compare elements one by one, $\mathcal{O}(n)$. Taking pivots, ideally, we half divide the list every step, so the depth of recursion is $\mathcal{O}(\log n)$. However, in the worst case, when the list is already sorted and we always take the smallest (largest) element as pivot, the depth of recursion can go to $\mathcal{O}(n)$. As a result, the average time-complexity for qsort is $\mathcal{O}(n\log n)$, while worst case is $\mathcal{O}(n^2)$.
