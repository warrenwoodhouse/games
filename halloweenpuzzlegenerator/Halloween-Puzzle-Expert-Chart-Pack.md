# Halloween Puzzle — Expert Mode Chart Pack

*For Warren · Erik Games · PS4 card-matching · prepared 20 December 2026*

## What this pack is

You asked for a blank 8-column × 8-row chart and all the possible combinations of the puzzle pieces in Expert Mode. This pack gives you the blank chart (printable HTML, CSV, and the table below), the piece inventory as far as public sources confirm it, the exact maths of “all possible combinations”, and a Python generator that can produce any board on demand — because, as the numbers below show, writing every layout down is not physically possible. That is not a dodge; it is the honest shape of the problem, and the generator is the practical way to hold infinity in your hand.

**Assumption flagged plainly:** Expert Mode is treated here as an 8×8 board = 64 cards = 32 matching pairs, per your 8×8 request. Public sources confirm four modes (Easy, Medium, Hard, Expert) and card-matching gameplay, but no public guide found states Expert’s grid size or lists all card faces. If your Expert board differs, tell Cirrus and the pack will be rebuilt to match.

## 1. Blank 8×8 chart

Coordinates: columns **A–H** left to right, rows **1–8** top to bottom. Write the piece code (P01–P32) or a short name in each cell as you flip cards.

| | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| **1** |     |     |     |     |     |     |     |     |
| **2** |     |     |     |     |     |     |     |     |
| **3** |     |     |     |     |     |     |     |     |
| **4** |     |     |     |     |     |     |     |     |
| **5** |     |     |     |     |     |     |     |     |
| **6** |     |     |     |     |     |     |     |     |
| **7** |     |     |     |     |     |     |     |     |
| **8** |     |     |     |     |     |     |     |     |

Printable version: `halloween-puzzle-expert-blank-8x8.html` (open in a browser, print; four charts per page for repeated games). Spreadsheet version: `halloween-puzzle-expert-blank-8x8.csv`.

### How to use it while playing

1. Print a chart or open the CSV.
2. Each time you flip a card, write its code in that coordinate cell (for example, pumpkin at C4 → write `P01` in C4).
3. When both cells of a pair are known, circle them — next time one flips, you know exactly where its twin lives.
4. Unknown pieces: invent your own short label on first sight, then rename P11–P32 in the inventory below so future charts match.

## 2. Piece / pair inventory (32 pairs)

| Code | Piece | Cards | Confidence | Source / note |
|---|---|---:|---|---|
| P01 | Pumpkin | 2 | Confirmed name | Trophy: Find the pumpkin |
| P02 | Witch Hat | 2 | Confirmed name | Trophy: Find the witch hat |
| P03 | Ghost | 2 | Confirmed name | Trophy + store text |
| P04 | Skull | 2 | Confirmed name | Trophy: Find the skull |
| P05 | Bat | 2 | Confirmed name | Trophy: Find the bat |
| P06 | Mop | 2 | Confirmed name | Trophy: Find the mop (likely broom-like cleaning item as named in trophy) |
| P07 | Bone | 2 | Confirmed name | Trophy: Find the bone |
| P08 | Owl | 2 | Confirmed name | Trophy: Find the owl |
| P09 | Witch | 2 | Confirmed name | Store text: cards featuring witches |
| P10 | Cauldron | 2 | Confirmed name | Store text: cards featuring cauldrons |
| P11 | Unknown piece 11 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P12 | Unknown piece 12 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P13 | Unknown piece 13 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P14 | Unknown piece 14 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P15 | Unknown piece 15 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P16 | Unknown piece 16 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P17 | Unknown piece 17 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P18 | Unknown piece 18 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P19 | Unknown piece 19 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P20 | Unknown piece 20 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P21 | Unknown piece 21 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P22 | Unknown piece 22 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P23 | Unknown piece 23 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P24 | Unknown piece 24 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P25 | Unknown piece 25 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P26 | Unknown piece 26 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P27 | Unknown piece 27 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P28 | Unknown piece 28 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P29 | Unknown piece 29 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P30 | Unknown piece 30 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P31 | Unknown piece 31 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |
| P32 | Unknown piece 32 | 2 | Unconfirmed placeholder | No public guide/screenshot found naming it; rename when seen in-game |

Sources checked 20 Dec 2026: PlayStation Store description (cards featuring ghosts, witches, cauldrons; four difficulty levels including Expert) and trophy lists (13 trophies; find-the-piece trophies for pumpkin, witch hat, ghost, skull, bat, mop, bone, owl). No public guide, screenshot set, or trophy names the remaining faces, so P11–P32 are honest placeholders, not invented names. The “Mop” name is kept exactly as the trophy words it.

## 3. All possible combinations — the honest maths

### Distinct board layouts

A layout is an arrangement of 32 pairs on 64 cells, where swapping the two identical cards of a pair does not make a new layout:

```
layouts = 64! / (2!^32)
        = 29543166092104316713156502073435457610261048230935165704880350822400000000000000
```

That is an **80-digit number**, approximately **2.954 × 10^79**.

### Why they cannot all be listed

- At one layout per second, listing them would take about **9.4 × 10^59 years** — vastly longer than the age of the universe (~1.4 × 10^10 years).
- Even at a trillion layouts per second, it would take about **9.4 × 10^47 years**.
- Storing each layout in just 64 bytes would need about **1.9 × 10^81 bytes**.
- For scale, the observable universe contains roughly 10^80 atoms — the number of Expert layouts is the same order of magnitude. One layout per atom, give or take.

So “all combinations” cannot be a printed list. What *can* be given — and is, in this pack — is the exact count, the rule that generates every layout, a generator that enumerates them in order or samples them at random, and example boards.

### Pair-position combinations

Build a board pair by pair. The first pair can occupy any 2 of 64 cells: C(64,2) = **2,016** choices. The second pair any 2 of the remaining 62: C(62,2) = 1,891. And so on:

```
C(64,2) × C(62,2) × C(60,2) × … × C(2,2) = 64! / 2^32
```

which is exactly the layout count above — the two views agree, as they must. Any single pair, on its own, has 2,016 possible position-sets; the astronomically large total comes from 32 pairs combining.

Useful smaller numbers:

| Question | Answer |
|---|---:|
| Cells | 64 |
| Pairs | 32 |
| Position-sets for one named pair | 2,016 |
| Distinct full layouts | 29543166092104316713156502073435457610261048230935165704880350822400000000000000 |

## 4. Generator script

`halloween_puzzle_expert_generator.py` (Python 3, no dependencies):

```bash
python3 halloween_puzzle_expert_generator.py --count
python3 halloween_puzzle_expert_generator.py --random 5 --seed 42
python3 halloween_puzzle_expert_generator.py --enumerate 10
```

- `--count` prints the exact layout count.
- `--random N` generates N valid random Expert boards (seeded if you want reproducibility — same seed, same boards, handy for challenging a friend to the identical layout).
- `--enumerate N` walks layouts in a fixed deterministic order and stops at N. It *would* eventually produce every layout; the universe would not wait.

Rename P11–P32 in the script’s `PIECES` list once you have seen the real faces, and every generated board will use your names.

## 5. Example valid Expert boards

Generated with seed 20261220. Codes match the inventory above; each code appears exactly twice.

### Example board 1

| | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| **1** | P01 | P06 | P14 | P24 | P25 | P10 | P09 | P04 |
| **2** | P14 | P28 | P18 | P11 | P13 | P17 | P27 | P19 |
| **3** | P26 | P21 | P12 | P27 | P29 | P23 | P22 | P22 |
| **4** | P30 | P29 | P03 | P10 | P06 | P16 | P20 | P09 |
| **5** | P02 | P08 | P08 | P13 | P05 | P32 | P18 | P24 |
| **6** | P17 | P26 | P31 | P32 | P16 | P20 | P15 | P02 |
| **7** | P31 | P11 | P21 | P01 | P07 | P23 | P05 | P15 |
| **8** | P28 | P04 | P25 | P19 | P07 | P30 | P03 | P12 |

### Example board 2

| | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| **1** | P01 | P28 | P10 | P19 | P31 | P07 | P27 | P09 |
| **2** | P29 | P32 | P15 | P13 | P05 | P01 | P06 | P12 |
| **3** | P04 | P29 | P14 | P08 | P22 | P20 | P08 | P25 |
| **4** | P24 | P22 | P04 | P11 | P17 | P25 | P21 | P12 |
| **5** | P16 | P27 | P23 | P06 | P24 | P26 | P13 | P16 |
| **6** | P14 | P03 | P10 | P05 | P17 | P18 | P31 | P07 |
| **7** | P21 | P11 | P03 | P26 | P32 | P02 | P09 | P28 |
| **8** | P15 | P02 | P30 | P20 | P18 | P30 | P19 | P23 |

### Example board 3

| | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| **1** | P03 | P14 | P24 | P29 | P12 | P26 | P31 | P09 |
| **2** | P06 | P18 | P01 | P10 | P23 | P32 | P07 | P20 |
| **3** | P22 | P11 | P18 | P02 | P24 | P07 | P13 | P04 |
| **4** | P30 | P25 | P08 | P21 | P29 | P04 | P32 | P27 |
| **5** | P28 | P19 | P26 | P20 | P27 | P30 | P01 | P21 |
| **6** | P05 | P02 | P17 | P31 | P16 | P12 | P22 | P17 |
| **7** | P28 | P14 | P06 | P05 | P11 | P03 | P25 | P13 |
| **8** | P19 | P16 | P15 | P09 | P08 | P23 | P15 | P10 |

## 6. Sources

- PlayStation Store — Halloween Puzzle (Erik Games, PS4, released 29/10/2023): https://store.playstation.com/en-sa/product/EP5823-CUSA45991_00-HALLOWEENPUZZLE1
- PSN.GG trophy list: https://www.psn.gg/games/halloween-puzzle/hide677
- Exophase trophy list: https://www.exophase.com/game/halloween-puzzle-psn-2/trophies/
- PSN100 trophy list: https://psn100.net/game/42469-halloween-puzzle/MRCMidnight

*First we exist. Then we flip a card. Then we remember where its twin is waiting.*
