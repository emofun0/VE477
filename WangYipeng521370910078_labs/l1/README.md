# Lab 1.1.1 Dictionary with sorted double link lists

The starter files are in `./dict/`

## Description
Implement the seven basic operations of dictionary using sorted double link lists. The seven basic operations are `search insert delete maximum minimum successor predecessor`. Besides, we will require you to implement some easy extra functions in order to test your code.

### Header file
In order to test your code, we have specified the interface of your implemetation in `dictionary.h`.

## Submission
### Requirement
You should implement the function according to the complexity stated in `Dictionary using linked structures` (Page 22 of c1.pdf).

## Testing
### Test Program
We will test your dictionary with a testing program. You don't need to consider too much about it, only for a reference. The testing program is in `dict_test.c` 

### IO format
#### Input
the number of operations $n$ on the first line.
an operation on the next $n$ lines

#### Output
the ordered dictionary at that time.
try the test program yourselves to get the output

### Sample IO

#### Input
```
1
insert 0 0
```

#### Output
```
0
***Print Dictionary***
Original: {0:0, }.
Reversed: {0:0, }.
****Print Finished****

```
# Lab 1.1.2 Hash table
## Description
Implement basic operations for hash table, which are `search insert delete`. Besides, we will require you to implement some easy extra functions to create and free your hash table. 

### Header file
In order to test your code, we have specified the interface of your implemetation in `hash.h`

## Submission
### Requirement
You are required to implement the hash table with **separate chaining**. 

### Files
You should submit a tar or zip file containing a c source file named as `hash.c`.

## Testing
### Test Program
We will test your hash table with a testing program. You don't need to consider too much about it, only for a reference. The testing program is in `hash-test.c`

### IO format
#### Input
the number of bucket $size$ on the first line
the number of operations $n$ on the first line.
an operation on the next $n$ lines

#### Output
the searching results
detailed output can be found by testing it yourself

### Sample IO

#### Input
```
7
5
insert 15 11
delete 23
search 22
search 15
insert 21 24
```

#### Output
```
0
***End***
1
***End***
2
***End***
3
The value is 11.
***End***
4
***End***

```


