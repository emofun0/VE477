# ECE477 project
 
## Authors
 
Team members: 

-Yipeng Wang 521370910078\
-Min Yao 521370910010\
-Shushen Lu 521370910033

## Getting started

Clone this repository. Then run `git lfs install`. If you see any error, make sure `git-lfs` is
 properly installed and try again.

*Important:* never "force add" files. If some files are ignored and you think they are necessary,
 please contact the teaching team.
 
### Repo content

- `project477.sty`: the project style file
- `problem-i.tex`: file containing the work for problem i
- `problem-i_a.png`: image used in problem i
- `catalog.tex`: file used to compile the whole catalog into a single file
- `authors.tex`: file with the list of authors

### Working on a topic

1. select a problem to solve, e.g. 12
2. create a corresponding `problem-12.tex` file, based on the two samples provided (12 and 78)
3. do not mess up the setup:
    - DO NOT ADD anything in the preamble of the problem `.tex` file
    - DO NOT EDIT the style file
    - if you need special packages, please contact the teaching team

4. tables and figures:
    - for tables follow the format in sample problem 78 (ie. use booktabs package)
    - for figures name the external files with respect to the problem they belong to and add `_letter` at the end, eg. `problem-12_a.png`, `problem-12_b.png`, etc.

5. compile either each problem individually or the whole catalog

6. if compilation fails, fix the code. 

**Submissions that fail compiling on the server will be REJECTED**

### Compiling

Files can be compiled in different ways. To adjust the compilation strategy open `catalog.tex` and check line 8 to 10. 

```tex
%\usepackage[tcbox]{project477}
%\usepackage{project477}
\usepackage[turnitin]{project477}
```

If no option is given, then the whole catalog is compiled without nice boxes (useful if `tcolorbox`
package is not available in your installation. The `tcbox` option enables `tcolorbox` for a better
looking result. **For Canvas submission use the `turnitin` option** as it creates a single file
including only your problems. Submitting a regular version of the catalog will increase your turnitin score, i.e. plagiarism level.

*Note:* it is recommended to compile using XeTeX or LuaTeX.

## Further notes

### Bibliography


- for each problem create a `.bib` file, eg. `problem12.bib` 
- include all necessary reference 
- **do not copy/paste** the project content or you will be sent to HC

Warning: 
- compilation is done using biblatex, ensure it is installed on your computer 
- **do not use** bibtex for the bibliography

### Coding style

- do not create a new line using `\\`, simply skip a line in your source code 
- do not use `\newpage` or similar commands: this will cause issues when compiling the final catalog
- for tables use booktabs
- as much as possible use vector pictures, and always ensure images can clear. eg. no pixellised JPEG file

### AI with OCaml 

It is possible to work on AI using OCaml! For a basic startup, refer to
https://discuss.ocaml.org/t/is-it-possible-to-use-machine-learning-and-deep-learning-frameworks-through-ocaml/4570 

*Reminder:* implementation is **optional**, so no need to panic or jump to python...

## Submitting work
 
 Do not create any new folder and make sure your submission is on master branch. 

*Note:* when submitting p2, problems of both p1 and p2 should appear in master branch. Similarly,
 p3 submission should contain all work form p1, p2, and p3.

Make sure to only use [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/).

Don't forget to update the Changelog and release with tags `p1`, `p2`, or `p3` depending on the submitted work.


