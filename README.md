# One extra recovery requirement in finite pinwheel covering

[Michael S. Moniz](https://orcid.org/0009-0002-7869-5183) · Solo Artificial Intelligence Laboratory · Paper II

[Paper II on Zenodo](https://doi.org/10.5281/zenodo.25404397) · [Read the paper](SAIL_Pinwheel_One_Strict_v1_0.pdf) · [Plain text](SAIL_Pinwheel_One_Strict_v1_0.txt) · [Python solver](pinwheel.py) · [Paper I on Zenodo](https://doi.org/10.5281/zenodo.25315527)

**Preprint v1.0 · 18 December 2026 · No external peer review**

Suppose seven tasks each need three visits. One of them must wait ten slots between visits, three slots longer than a round. How many other tasks have to come back early?

| Minimum gaps of the other six tasks | Total slack | Fewest tasks returning early | Fewest early returns |
| --- | ---: | ---: | ---: |
| 4, 5, 6, 6, 6, 6 | 9 | 3 | 3 |
| 5, 5, 5, 6, 6, 6 | 9 | 4 | 4 |

Slack is the difference between the length of a round and a task’s minimum gap. Both examples have nine units of slack. In the first, a single task can supply all three units needed for one transition. In the second, each transition needs at least two tasks.

## What the paper proves

There are $n$ tasks with $k$ visits each. Exactly one task requires a gap $n+a$ with $a>0$. Every other task has a minimum gap at most $n$. A schedule is in rounds if each consecutive block of $n$ slots, starting at slot one, contains each task exactly once.

Theorem 1 characterizes feasibility. The exceptional task must fit, so $(k-1)a \le n-1$. The remaining tasks must supply $k-1$ disjoint groups of slack at least $a$ each. Together these conditions suffice. The smallest possible number of tasks used in the groups equals both minima in the table, and one schedule in rounds attains both.

Theorem 2B asks when a particular schedule must itself be in rounds. Under its tight slack condition and the stated limit on affected tasks, five visits allow a repeated task in a row for some data with six tasks, then again with nine or more. Seven and eight are excluded. Every feasible instance in the one-exceptional-task model still admits a schedule in rounds. See pages 6 and 10 for the exact conditions and page 18 for three schedules side by side.

The paper also gives a counting formula, complexity results and an exact algorithm. Its scope is the case of one exceptional task. The unrestricted three-visit problem remains outside these results.

## Try the two examples

From the extracted directory, run the following commands with Python 3.10 or newer and assertions enabled.

```sh
python3 -I pinwheel.py solve 3 10 4 5 6 6 6 6
python3 -I pinwheel.py solve 3 10 5 5 5 6 6 6
```

The first integer after `solve` is the visit count. The remaining integers are the minimum gaps, one per task in label order. The solver expects exactly one gap above the number of tasks. It prints the common minimum and a schedule with labels numbered from 1, or `Infeasible`. Large cases can require exponential space.

## Reproduce Section 7

```sh
python3 -I pinwheel.py
```

The main command uses only the Python standard library. A successful run ends in `PASS`. [Reference output](verification/main.log) includes 16,136 comparisons of the group algorithms, a separate search over 680 small profiles, and 43,524 schedules in the construction tests.

The optional profile check requires python-sat with CaDiCaL 1.9.5. In a virtual environment the following commands reproduce the configuration used for the [solver output](verification/optional.log).

```sh
python3 -m pip install python-sat==1.9.dev27
python3 -I pinwheel.py sat
```

The optional solver uses structural results from Section 3B. It agrees with direct search on all 276 small profiles. Each positive result is checked against the slot rules. The negative answers have no separately checked certificates. The two zero totals on page 16 also follow from the theorem.

## Check or rebuild the PDF

The supplied PDF can be checked with PyMuPDF alone. To rebuild, use the Typst Python package and PyMuPDF. The tested package versions are below.

```sh
python3 -m pip install PyMuPDF==1.26.6 typst==0.15.2
python3 tools/check_pages.py
python3 tools/typeset.py rebuilt.pdf
```

The [page check](verification/pages.log) covers the 60 cells on page 6, the schedules on pages 10 and 18, and the solver table on page 16. The [Typst source](source/paper.typ) uses Libertinus Serif, New Computer Modern Math, IBM Plex Sans, DejaVu Sans Mono and a CJK fallback for the full-width plus sign. On the build system this fallback was Noto Sans CJK JP. Font availability may affect the layout. The rebuild command writes a new file.

## Citation and licenses

Moniz, M. S. (2026). *One extra recovery requirement in finite pinwheel covering* (Version 1.0). Zenodo. [https://doi.org/10.5281/zenodo.25404397](https://doi.org/10.5281/zenodo.25404397). Preprint.

Michael S. Moniz directed the research. Astra (ChatGPT) developed the proofs, manuscript and checker. Claude contributed to the question about affected tasks, the pattern for unit extra gap and the verification. The paper describes the AI assistance on page 17. It makes no claim of publication priority or formal verification in Lean.

© 2026 Michael S. Moniz. The paper, manuscript source, figures and documentation use [CC BY-NC-SA 4.0](LICENSE-PAPER.txt). Python code uses [Apache 2.0](LICENSE-CODE.txt).
