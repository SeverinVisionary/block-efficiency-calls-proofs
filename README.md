# Proofs of Lemmas 14, 15, 17, 18 and 19

Supplement to the paper "When does maximum block efficiency minimize target calls?" by Hanyu Yang.
DOI: [10.5281/zenodo.25404998](https://doi.org/10.5281/zenodo.25404998).

The paper bounds the loss ratio of efficiency-optimal verification for two drafts of length two by
R_{2,2} <= 32/(10 + 2 sqrt 2 - 2/e). Its Section 6 states five lemmas that, with Proposition 13 and Lemma 11,
give this bound. This supplement holds their proofs. Lemma, example and equation numbers follow version 1 of the paper (December 2026), and the setup of Section 6 is
repeated so that each statement can be read next to its proof.

## Files

- `supplement.pdf`: the proofs (3 pages).
- `supplement.tex`: its LaTeX source.
- `reproduce.sh`: checks every file against `SHA256SUMS`, then rebuilds the PDF with `tectonic` or
  `pdflatex` if one is installed and compares its text with `supplement.pdf`. It needs `shasum` or
  `sha256sum`, and `pdftotext` for the rebuild check.
- `SHA256SUMS`, `CITATION.cff`, `LICENSE`.

## Not claimed

The supplement proves the five lemmas only. The rest of the argument for the bound (Proposition 13,
Lemma 11 and equation (14) of the paper) is in the paper. The proofs here have not been peer reviewed.

## Use of AI tools

How AI tools were used in this work, these proofs included, is described in the disclosure section of the
paper.

## Licence

CC BY 4.0. `reproduce.sh` is also available under the MIT License. See `LICENSE`.
