# Unique minimizing axes of admissible Hilbert cubes through dimension seven

## Original statement

For $n\ge1$ let $A$ be a set of $n$ positive integers. Write $H(A)=\{\sum_{x\in T}x:T\subseteq A\}$. Require $|H(A)|=2^n$. Call the cube admissible if for every prime $p$ at least one residue modulo $p$ is absent from $H(A)$. Write $a(n)$ for the least diameter $\sum_{x\in A}x$ of such an admissible cube.

For each dimension from $1$ to $7$, the unique axis set attaining $a(n)$ is the corresponding row below.

$\{2\}$  
$\{2,6\}$  
$\{2,12,18\}$  
$\{10,12,18,42\}$  
$\{20,30,42,78,132\}$  
$\{42,110,156,240,270,420\}$  
$\{190,330,462,1020,1092,1890,2808\}$

## Source or original work

Jacek Szymkowiak established the uniqueness of the seven minimizing axis sets by exhaustive search in Minimal admissible Hilbert cubes.

## Definitions and assumptions

The empty sum is $0$. Axes are distinct positive integers, listed in increasing order. A missing residue may depend on $p$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Jacek Szymkowiak on minimum diameters of admissible and prime Hilbert cubes

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A398/A398220.seq

Paper 6b2f0965261a73f3bc59e0ce / 5 / root

SHA-256: b3a042955637456347f98cce490c606354a21fdc9a4193220b967667dbc2392b

Jacek Szymkowiak, OEIS A398220, revision twenty one, lines three through seven, unique minimizing sets of axes.

%N A398220 Minimum diameter of an admissible nondegenerate Hilbert cube of dimension n: least s(1) + ... + s(n) over positive integers s(1) < ... < s(n) such that all 2^n subset sums are distinct and, for every prime p, they miss at least one residue class modulo p.
%C A398220 The set H = {Sum_{i in S} s(i) : S subset of {1..n}} is a Hilbert cube (subset-sum cube) with 2^n distinct elements and diameter max(H) - min(H) = s(1) + ... + s(n). "Admissible" is meant in the sense of the prime k-tuple conjecture: H does not cover all residue classes modulo any prime p. A set of 2^n primes, all greater than 2^n, is necessarily admissible; conversely, by the Hardy-Littlewood prime k-tuple conjecture, every admissible H has infinitely many translates m + H consisting entirely of primes. Thus a(n) is conjecturally the smallest possible diameter of a set of 2^n primes, all greater than 2^n, forming a nondegenerate n-dimensional Hilbert cube.
%C A398220 Only primes p <= 2^n need to be checked, since H has 2^n elements.
%C A398220 Admissibility modulo 2 forces all s(i) to be even.
%C A398220 For n <= 7 the minimizing axis set is unique: n=1: (2); n=2: (2, 6); n=3: (2, 12, 18); n=4: (10, 12, 18, 42); n=5: (20, 30, 42, 78, 132); n=6: (42, 110, 156, 240, 270, 420); n=7: (190, 330, 462, 1020, 1092, 1890, 2808).
