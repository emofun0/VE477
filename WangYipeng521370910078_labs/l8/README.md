## 1
### 1
Linear programming (LP) is a kind of problems which study the extreme values of linear functions under linear constraints.

### 2
m cities want resources from other n cities, considering different costs for transportation and different amount reserves for the n cities, how to arrange transportation so that overall cost is minimized is a LP problem.

### 3
standard form:

maximize $~~~~~~\sum_{j=1}^n c_j x_j$

Subject to

$~~~x_{n+i}=b_i-\sum_{j=1}^n a_{ij} x_j ~~~$ for $i = 1, 2, ..., m$

$~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~x_j \geq 0~~~$ for $j = 1, 2, ..., n+m$

slack form:

Rearrange the equations so that each variable is explicitly expressed in terms of others, for computational purposes later in a simplex method.

### 4
There are many algorithms to solve LP: simplex method, dual method, graphical method, etc.

Simplex method:

Simply speaking, this method works by moving along the edges of the convex polytope of the constraints. It's because the optimal solution always lies at one of the vertices.

First start at a vertex that is feasible, then repeatedly move to adjacent vertices that improves (or maintains) the objective function value. Continue this process until no improvements could be made, and that vertex is the optimal solution.

### 5
In LP, every primal problem has it's dual problem. The dual problem is transformed from the primal, by reversing the objective function and constraints, and turn maximum into minimum, etc.

If the primal problem is hard to solve, but its dual is simple, solving the dual gives the same optimal solution as the primal problem. There are also algorithms like dual simplex method, that can iterate on infeasible points in primal space, if they are feasible in dual space.

## 2
### 1
a) standard form:

maximize $~~~~~~-2 x_1 + 3 x_2$

Subject to

$~~~x_1 + x_2 =7$

$~~~x_1 - 2 x_2 + x_3 =4$

$~~~x_1 \geq 0,~x_2 \geq 0,~x_3 \geq 0$

b) slack form:

maximize $~~~~~~21-5 x_1$

Subject to

$~~~x_2 =7-x_1$

$~~~x_3 =18-3x_1$

$~~~x_1 \geq 0,~x_2 \geq 0,~x_3 \geq 0$

### 2
$z_{max} = 28$, when $x_1=8, x_2=4, x_3=0$. I didn't write the process of the simplex method, including many updated table, because the margin of this page is too small.