# Eight projections and perimeter can miss a conducting path

RahSwe · 30 December 2026 · Unrefereed

## Practical example in plain language

When a reconstructed sample might carry current, test for an unbroken path or take an extra measurement. Eight projections and the outline length can still leave connectivity uncertain.

## Study materials

[Paper (PDF)](Paper.pdf) · [Lean certificate](Proof.lean) · [Python calculation](check.py) · [Results](results.txt)

![Eight projections agree. Only the image on the left has a continuous occupied path between the side boundaries.](Figure.png)

*Eight projections agree. Only the image on the left has a continuous occupied path between the side boundaries.*

In the two 18 by 25 binary images in [the output](results.txt), # is an occupied site. A connection can use horizontal or vertical nearest neighbors. The images each have 53 occupied sites, exposed perimeter 142, identical edge columns and identical line sums along eight directions. Only the first has a left-to-right connection. This is a geometric obstruction in an idealized connectivity model, not an experiment in a physical material.

The primitive directions are (1,0), (0,1), (1,±1), (1,±2), (1,±4). For direction (a,b), the line index of pixel (x,y) is bx−ay. No averaging or rounding is involved.

## Construction

Begin with one unit mass. For each chosen direction subtract a translated copy of the current signed array from itself. The translation is parallel to that direction, annihilating the corresponding line sums. All translation operators commute, so previous zero sums are preserved. [check.py](check.py) specifies the displacements. The 64 surviving coefficients are ±1. The positive and negative supports give two images to which the same foreground can be added.

The baseline row y = 2 has gaps at x = 7 and 10. Only the second gap has a permanent detour, via y = 0. The signed array alternately fills the first or the second gap. A blank row above the baseline separates the rest of the array from this path. Its other sites are strictly inside the left and right edges.

This obstruction extends to any finite collection of rational directions if image size may increase. Include the horizontal direction and choose horizontal displacement three. Give every other displacement a positive even vertical component exceeding the sum of all earlier vertical components, by scaling its primitive vector. Each subset of nonhorizontal displacements then occurs on a distinct even row. On each row the two signed sites are three columns apart. Translate and pad to put the extreme sites strictly inside the vertical boundaries. Install the same baseline and detour as above. Every upper site is isolated. Each alternative gate has exactly two occupied neighbors when added. Thus perimeter, area, boundary columns and all requested projections match while crossing changes. The compact eight-direction example uses smaller displacements and checks perimeter separately.

## Verification

[Proof.lean](Proof.lean) checks line profiles packed in base 64 with at most 53 points per bin, both perimeters, a path reached within 21 moves, and a disjoint fixed point of the second flood fill. Two guard bits separate rows. The induction extends blockage to all subsequent steps. [check.py](check.py) uses explicit coordinates and a separate graph traversal. The general construction is a written argument.

The underlying switching operation is classical. See [Hajdu and Tijdeman](https://math.unideb.hu/sites/default/files/inline-files/disctom8.pdf). The specific question here is whether exact perimeter and fixed side contacts eliminate crossing ambiguity. No minimal-size claim is made.

## Reproduction and credits

From this directory, run `lean -DwarningAsError=true Proof.lean` with Lean 4.34.0 and `python3 check.py` with Python 3.9 or later and assertions enabled.

RahSwe requested the study. OpenAI Codex developed the construction, wrote the checks and drafted the paper. Priority remains open. The text is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) and the code under [Apache 2.0](../LICENSE).
