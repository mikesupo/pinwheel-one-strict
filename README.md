# One extra recovery requirement in finite pinwheel covering

[Michael S. Moniz](https://orcid.org/0009-0002-7869-5183) · Solo Artificial Intelligence Laboratory · Pinwheel II

**[Preprint v1.1](https://doi.org/10.5281/zenodo.25471237) · 20 December 2026**  
[Paper](SAIL_Pinwheel_II_v1_1.pdf) · [Plain text](SAIL_Pinwheel_II_v1_1.txt) · [Interactive examples](https://suposystem.ai/research/pinwheel-one-strict/)

One task needs more than a full round between visits. How many other tasks must return early? A schedule in rounds can minimize both the number of early returns and the number of tasks that make them. The paper characterizes when a schedule exists, gives exact counts under specified hypotheses and studies the complexity of these questions.

## Reproduce the results

* [Paper, solver, 50 Lean modules and checks](SAIL_Pinwheel_II_Sources_v1_1.zip)
* [Counted verifier supplement](SAIL_Pinwheel_II_Counted_Verifier_v1_1.zip)

Keep the projects separate. From each project root run `(cd lean && python3 -I verify.py)` with Lean 4.19.0 and its Lake on PATH. The supplement includes the 50 main modules and adds five. Each archive includes a SHA256SUMS file and reference logs.

Pages 19–26 map the proofs to the paper. Lean checks Theorems 1, 2, 2B and 4 in the stated scope, both counting formulas and the reduction from numerical matching. The supplement proves agreement of the two verifiers on all inputs and a bound of 140 n³ on the explicit tick count. Source inspection checked the unit-cost interpretation. This bound does not measure elapsed time or bit operations.

The full complexity classifications, upstream hardness argument, bit costs, algorithmic running times, and separate cost and extremal corollaries remain outside the Lean proofs. The manuscript and project notes credit the AI assistance and review. This preprint has not undergone external peer review.

## Previous edition and licenses

The original files remain available in [v1.0 on GitHub](https://github.com/mikesupo/pinwheel-one-strict/releases/tag/v1.0) and [v1.0 on Zenodo](https://doi.org/10.5281/zenodo.25404397). The first edition used written proofs and finite computation. The uncompressed source, tools and verification directories at the repository root reproduce v1.0. Use the two linked archives for the v1.1 sources, formal proofs, build scripts and reference logs. The Python solver is unchanged.

© 2026 Michael S. Moniz. Paper, figures and documentation use [CC BY-NC-SA 4.0](LICENSE-PAPER.txt). Python and Lean code use [Apache 2.0](LICENSE-CODE.txt).
