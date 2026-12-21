#!/usr/bin/env python3
"""Halloween Puzzle Expert Mode (8x8, 32 pairs) board generator.

All possible layouts: 64! / (2!^32)  (see README for exact value).
This script can:
  * print the exact count (--count)
  * generate random valid boards (--random N --seed S)
  * enumerate layouts in lexicographic order (--enumerate N) -- N is a cap;
    enumerating ALL is physically impossible, so it stops at N.
Pieces P01-P10 are source-confirmed names; P11-P32 are placeholders
until Warren identifies them in-game. Edit PIECES to rename.
"""
import argparse, itertools, math, random, sys
PIECES = ["Pumpkin","Witch Hat","Ghost","Skull","Bat","Mop","Bone","Owl",
          "Witch","Cauldron"] + [f"Unknown {i:02d}" for i in range(11,33)]
COLS="ABCDEFGH"
def fmt(board):
    lines=["    "+"  ".join(COLS)]
    for r in range(8):
        lines.append(f"{r+1:>2}  "+" ".join(f"{board[r*8+c]:>3}" for c in range(8)))
    return "\n".join(lines)
def legend(board):
    used=sorted(set(board))
    return "\n".join(f"  {c:>3} = {PIECES[int(c[1:])-1]}" for c in used)
def random_board(rng):
    deck=[f"P{i:02d}" for i in range(1,33) for _ in range(2)]
    rng.shuffle(deck); return deck
def enumerate_boards(cap):
    # Distinct permutations of multiset via recursive placement of pairs.
    # Yields boards (lists of codes) in a deterministic order, up to cap.
    board=[None]*64; produced=0
    def rec(pair):
        nonlocal produced
        if produced>=cap: return
        if pair>32:
            produced+=1; yield list(board); return
        empty=[i for i,v in enumerate(board) if v is None]
        code=f"P{pair:02d}"
        for a,b in itertools.combinations(empty,2):
            board[a]=board[b]=code
            yield from rec(pair+1)
            board[a]=board[b]=None
            if produced>=cap: return
    yield from rec(1)
def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--count',action='store_true',help='print exact number of layouts')
    ap.add_argument('--random',type=int,default=0,metavar='N',help='generate N random valid boards')
    ap.add_argument('--enumerate',type=int,default=0,metavar='N',help='enumerate first N layouts (capped)')
    ap.add_argument('--seed',type=int,default=None,help='random seed for reproducibility')
    a=ap.parse_args()
    if a.count or (not a.random and not a.enumerate):
        n=math.factorial(64)//(2**32)
        print(f"Distinct Expert layouts = 64!/(2!^32) = {n}")
        print(f"({len(str(n))} digits, approx {n:.6e})")
    rng=random.Random(a.seed)
    for i in range(a.random):
        b=random_board(rng)
        print(f"\nRandom board {i+1}" + (f" (seed {a.seed})" if a.seed is not None else ""))
        print(fmt(b)); print(legend(b))
    for i,b in enumerate(enumerate_boards(a.enumerate)):
        print(f"\nEnumerated board {i+1}"); print(fmt(b))
    if a.enumerate:
        print("\nNote: enumeration is capped. All layouts cannot be listed; see README.",file=sys.stderr)
if __name__=='__main__': main()
