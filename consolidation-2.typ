= Section 1: Induction
#divider()

1.1. Define a sequence by $a_0 = 1, a_1 = 3$, and $a_(n+2) = 3a_(n+1) - 2a_n$ for $n >= 0$. Consider the following "proof".

_Claim._ $a_n = 2^n$ for all $n >= 0$.

_Proof._ We use strong induction on $n$. For the base case, $a_0 = 1 = 2^0$. For the inductive step, let $n >= 0$ and suppose that $a_k = 2^k$ for every $k$ with $0 <= k <= n$. Then

$ a_(n+2) = 3a_(n+1) - 2a_n = 3 dot 2^(n+1) - 2 dot 2^n = 2^(n+2), $

so the claim holds for $n + 2$. This completes the induction.

a. Compute $a_2, a_3, a_4$ and find the smallest $n$ for which the claim is false.

$a_2 = 3 dot 3 - 2 dot 1 = 9 - 2 = 7$

$a_3 = 3 dot 7 - 2 dot 3 = 21 - 6 = 15$

$a_4 = 3 dot 15 - 2 dot 7 = 31$

The smallest $n$ for which the claim is false is $n = 1$, $a_1 = 3 != 2^1$

b. Identify precisely two logical gaps within the proof: what does the inductive step use that has not been established, and which cases are never covered?

- The claim 'holds' for $n+2$, but this is dependent on it holding for $n+1$, which has not been established.

- The case $n=1$ is never covered, as the base case only covers $n=0$, with $n=1$ as a grounded case never being touched.

- State, and prove by strong induction with the correct base cases, a closed form for $a_n$.

$ a_(n+2) = 3a_(n+1) - 2a_n $

$ a_0 = 1, a_1 = 3, a_2 = 7, a_3 = 15, a_4 = 31, ... $

Closed form: $2^(n+1) - 1$

_Proof._ We prove using strong induction. For the bases cases, $a_0 = 1 = 2^1 - 1$ and $a_1 = 3 = 2^2 - 1$. With induction hypothesis, let $a_k = 2^(k+1) - 1$. 

Therefore, $a_(k+1) = 2^(k+2) - 1$, and thus $a_(k+2) = 3(2^(k+2)-1) - 2(2^(k+1) - 1)$

$= 3(2^(k+2)) - 3 - 2(2^(k+1)) + 2$

$= 3(2^(k+2)) - 2(2^(k+1)) - 1$

$= 3 dot 2^(k+2) - 2^(k+2) - 1$

$= 2 dot 2^(k+2) - 1$

$= 2^(k+3) - 1$

$top$
#pagebreak()
1.2. 

a. Prove by induction that for every $n >= 1$,

$ sum_(i=1)^n 1/(i^2) <= 2 - 1/n. $

Base Case: $n = 1$

$ sum_(i=1)^1 1/(1)^2 = 1 $

$ 1 <= 2 - 1/1 $

$ 1 <= 1 checkmark $

Inductive Hypothesis:

$ sum_(i=1)^(n+1) 1/(i^2) equiv 1/(n+1)^2 + sum_(i=1)^n 1/i^2 $

$ 1/(n+1)^2 + 2 - 1/n <= 2 - 1/(n+1) $

$ 1/(n+1)^2 <= 1/n - 1/(n+1) $

$ 1/(n+1)^2 <= ((n+1)-n)/(n(n+1)) $

$ 1/((n+1)(n+1)) <= 1/(n(n+1)) $

$ 1/(n+1) <= 1/n checkmark $

b. Deduce why $sum_(i=1)^n 1/i^2 <= 2$ for all $n >= 1$.

$ lim_(i -> infinity) 1/i^2 = 0 $

$ sum_(i=1)^n 1/i^2 <= 2 - 1/n $

$ lim_(n=infinity) (2-1/n) = 2 $

$ therefore sum_(i=1)^n 1/i^2 <= 2 "for all" n >= 1. $

c. Explain why attempting to prove the bound $sum_(i=1)^n 1/i^2 <= 2$ directly by induction gets stuck at the inductive step, and what is the lesson for choosing the induction hypothesis.

Proving the limit directly using induction gets stuck because the RHS of the equation contains no instances of $n$, which is vital when performing the inductive step of substituting $n+1$. To choose the induction hypothesis, you must make sure that you have an equation with $n$ on both sides, so you can perform algebraic manipulation to prove your claim.
=
1.3. Prove by induction:

a. $sum_(i=1)^n i dot i! = (n+1)! - 1$ for all $n >= 1$;

Base Case: $n=1$

$ sum_(i=1)^1 1 dot 1! = 1 $

$ 1 = (1+1)!-1 $

$ 1 = 1 checkmark $

Inductive Hypothesis:

$ sum_(i=1)^(n+1) i dot i! equiv (n+1) dot (n+1)! + sum_(i=1)^n i dot i! $

$ (n+1) dot (n+1)! + (n+1)! - 1 = (n+2)! - 1 $

$ (n+1) dot (n+1)! + (n+1)! = (n+2)! $

$ (n+1)!((n+1) + 1) = (n+2)! $

$ (n+1)!(n+2) = (n+2)! $

$ (n+1)!(n+2) = (n+1)!(n+2) checkmark $

b. $sum_(k=0)^n k dot 2^k = (n-1) dot 2^(n+1) + 2$ for all $n >= 0$.

Base Case: $n = 0$

$ sum_(k=0)^(0) 0 dot 2^0 = 0 $

$ 0 = (0-1) dot 2^1 + 2 $

$ 0 = 0 checkmark $

Inductive Hypothesis:

$ sum_(k=0)^(n+1) k dot 2^k equiv (n+1) dot 2^(n+1) + sum_(k=0)^n  k dot 2^k $

$ (n+1) dot 2^(n+1) + (n-1) dot 2^(n+1) + 2 = n dot 2^(n+2) $

$ (n+1) dot 2^1 dot 2^n + (n-1) dot 2^1 dot 2^n + 2 = n dot 2^2 dot 2^n $

$ (n+1) dot 2 dot 2^n + (n-1) dot 2 dot 2^n + 2 = n dot 4 dot 2^n $

$ 2 dot 2^n ((n+1) + (n-1)) + 2 = n dot 2^n dot 4 $

$ 2 dot 2^n dot 2n + 2 = n dot 2^n dot 4 $

$ 4n dot 2^n + 2 = 4n dot 2^n + 2 $
=
1.4. _Full binary trees_ are defined by two rules:

#align(center)[
  (1) a single Leaf is a full binary tree;

  (2) if $L$ and $R$ are binary trees, then $"Node"(L,R)$ is a full binary tree.
]

For a tree $T$, define the number of leaves $cal(l)(T)$, the number of internal nodes $i(T)$, and the height $h(T)$ recursively:

#align(center)[
  $
  cal(l)("Leaf") = 1, & cal(l)("Node"(L,R)) = cal(l)(L) + cal(l)(R) \
  i("Leaf") = 0, & i("Node"(L,R)) = 1 + i(L) + i(R) \
  h("Leaf") = 1, & h("Node"(L,R)) = 1 + max(h(L), h(R))
  $
]

a. Prove, by structural induction that $cal(l)(T) = i(T) + 1$ for every binary tree $T$.

Base Case: $T$ is a Leaf.

If $T$ is a Leaf, then by definition, $cal(l)(T) = 1$, which is equal to $1 + i(T) = 1 + 0 = 1$

Inductive Hypothesis: $T$ is a Node.

If $T$ is a Node, then by definition $cal(l)(T) = cal(l)(L) + cal(l)(R)$, where $L$ and $R$ are full binary trees.

$cal(l)(T) = (1 + i(L)) + (1 + i(R)) = 2 + i(L) + i(R)$

$i("Node"(L,R)) + 1 = 1 + i(L) + i(R) + 1 = i(L) + i(R) + 2$

$cal(l)("Node"(L,R)) = i("Node"(L,R)) + 1$

b. Prove by $cal(l)(T) <= 2^h(T)$ for every full binary tree $T$.

Base Case: $T$ is a Leaf.

If $T$ is a Leaf, then by definition $cal(l)(T) = 1$, which is less than or equal to $2^h(T) = 2$

Inductive Hypothesis: $T$ is a Leaf.

If $T$ is a Node, then by definition $cal(l)(T) = cal(l)(L) + cal(l)(R)$, where $L$ and $R$ are full binary trees.

$cal(l)(L) <= 2^h(L) and cal(l)(R) <= 2^h(R)$

Let $m = max(h(L),h(R))$

$cal(l)(T) = cal(l)(L) + cal(l)(R) <= 2^h(L) + 2^h(R) <= 2^m +2^m = 2^(m+1) = 2^(1 + max(h(L),h(R))) = 2^h(T)$

= Section 2: Advanced Set Theory
#divider()
2.1. 

a. Prove, using algebraic set laws, that $A \\ (B union C) = (A \\ B) inter (A \\ C)$

$A \\ (B union C) = A inter overline((B union C))$

$= A inter overline(B) inter overline(C)$

$(A \\ B) inter (A \\ C) = (A inter overline(B)) inter (A inter overline(C))$

$= A inter overline(B) inter A inter overline(C)$

$= A inter overline(B) inter overline(C) checkmark$

b. Decide, with proof or counterexample, which of the following hold for all sets $A,B,C$:

i. $A inter (B Delta C) = (A inter B) Delta (A inter C)$

#smallcaps[Lhs]:

$A inter ((B inter overline(C)) union (C inter overline(B)))$

$(A inter B inter overline(C)) union (A inter overline(B) inter C)$

#smallcaps[Rhs]:

$(A inter B) Delta (A inter C)$

$(A inter B inter overline(A inter C)) union (A inter C inter overline(A inter B))$

$(A inter B inter (overline(A) union overline(C))) union (A inter C inter (overline(A) union overline(B)))$

$((A inter B inter overline(A)) union (A inter B inter overline(C))) union ((A inter C inter overline(A)) union (A inter C inter overline(B)))$

$(A inter B inter overline(C)) union (A inter overline(B) inter C)$

#smallcaps[Lhs] $=$ #smallcaps[Rhs], thus true.

$A union (B Delta C) = (A union B) Delta (A union C)$

#smallcaps[Lhs]:

$A union (B Delta C) = A union ((B inter overline(C)) union (C inter overline(B)))$

$= ((A union B) inter (A union overline(C))) union ((A union C) inter (A union overline(B)))$

#smallcaps[Rhs]:

$(A union B) Delta (A union C) = ((A union B) inter overline(A union C)) union ((A union C) inter overline(A union B))$

$(A union B inter (overline(A) inter overline(C)) ) union ((A union C) inter (overline(A) inter overline(B)))$

#smallcaps[Lhs] $!=$ #smallcaps[Rhs], so false.
=
2.3. On $ZZ$ define $a ~ b$ iff. $5 | a^2 - b^2$. Prove that $~$ is an equivalence relation and list its equivalence (in terms of residues $mod$ 5). How many classes are there?

Reflexivity: $a^2 - a^2 = 0$, which is divisible by 5. $checkmark$

Symmetric: $a^2 - b^2 = 5m$, $b^2 - a^2 = -5m$. $checkmark$

Transitive: Let $a~b$, and $b ~ c$.

$a^2 - b^2 = 5m$, $b^2 = a^2 - 5m$

$b^2 - c^2 = 5n$

$(a^2 - 5m) - c^2 = 5n$

$a^2 - c^2 = 5n + 5m$

$a^2 - c^2 = 5(n+m)$, $a~c checkmark$

Therefore, $~$ is an equivalence relation.
#pagebreak()
Equivalence classes:

$[0] = {(0, x) | 0 ~ x}$

$[1] = {(1, x) | 1 ~ x}$

$[2] = {(2, x) | 2 ~ x}$

b. On $ZZ$ define $T(a,b)$ iff. $|a - b| <= 1$. Which of reflexivity, symmetry and transitivity does $T$ satisfy? Justify.

Reflexivity: $|x - x| = 0 <= 1 checkmark$

Symmetry: $|a - b| != |b - a|$, as subtraction is not commutative. $crossmark$

Transitivity: Let $a = 1, b = 2, c= 3$

$|a - b| = 1 <= 1$

$|b - c| = 1 <= 1$

$|a - c| = 2 lt.eq.not 1 crossmark$

c. The set $A={1,..,6}$ is partitioned as ${{1,4},{2,5,6},{3}}$. Write down the corresponding equivalence relation as a set of ordered pairs. How many pairs does it contain?

${(1,1),(1,4),(4,1),(4,4),(2,2),(2,5),(5,2),(5,5),(5,6),(6,5),(6,6),(6,2),(2,6),(3,3)}$

14 pairs

d. How many different equivalence relations are there on ${1,2,3,4}$?

We can partition ${1,2,3,4}$ into:

${{1,2,3,4}}$

${{1},{2,3,4}}, {{2},{1,3,4}}, {{3},{1,2,4}}, {{4},{1,2,3}}, {{1,2},{3,4}}, {{1,3},{2,4}}, {{1,4}, {2,3}}$

${{1},{2},{3,4}}, {{3},{4},{1,2}}, {{1},{3},{2,4}}, {{2},{3},{1,4}},{{1},{4},{2,3}}, {{2},{4},{1,3}}$

${{1},{2},{3},{4}}$

There are 15 partitions, and thus 15 equivalence relations.

e. How many equivalence relations on ${1,2,3,4,5}$ have exactly two cases?

$binom(5, 1) = 5$ routes, when choosing a group of 1 and 4

$binom(5, 2) = 10$ routes when choosing a group of 2 and 3

There are 15 distinct equivalence relations.
#pagebreak()
2.4. Let $f: X -> Y$ be any function, and define $x approx x'$ iff. $f(x) = f(x')$. Prove that $approx$ is an equivalence relation on $X$.

Reflexivity: $f(a) = f(a) => a approx a' checkmark$

Symmetry: We can abstract $f(a) = f(b)$ to $x = y$. Therefore, $f(b) = f(a)$, as $y = x$ since equality is symmetric. Therefore, $a approx b and b approx a checkmark$

Transitivity: Let $a approx b$ and $b approx c$.

$f(a) = f(b)$

$f(b) = f(c)$

$f(a) = f(c)$

$a approx c checkmark$

= Section 3: Combinatorics I
#divider()

3.1. Product & Sum Rule:

a. A restaurant’s set menu consists of one starter (5 options), one main (7 options) and then
either one dessert (6 options) or a cheese board (2 sizes) or nothing. How many different set
meals are possible?

Case 1: With dessert

$5 times 7 times 6 = 210$ set meals.

Case 2: With a cheese board

$5 times 7 times 2 = 70$ set meals.

Case 3: With no third course

$5 times 7 = 35$ set meals.

$210 + 70 + 35 = 315$ distinct set meals.

b. How many 4-digit PINs are there in which no two _adjacent_ cells are equal?

$10 times 9 times 9 times 9 = 7290$

_On the first digit, there's 10 options. On the second, there's only 9. On the third, even though the first digit is now free, we still can't use the second. Same logic for the third._

c. Write $360 = 2^3 dot 3^2 dot 5$. 

i. How many positive divisors does 360 have?

$4 times 3 times 2 = 24$

_Each divisor must be made up of the prime factors._

ii. How many of them are perfect squares?

$2 times 2 times 1$

_Each prime must be raised to an even power._
#pagebreak()
iii. How many of them are odd?

$1 times 3 times 2 = 6$

_Odd times odd is odd._
=
3.2. Permutations & Factorials.

a. A shelf holds 4 distinct mathematics books, 3 distinct physics books and 2 distinct chemistry
books. In how many ways can they be arranged so that books of the same subject stay
together?

$3! times 4! times 3! times 2! = 1728$ arrangements.

b. How many anagrams are there of the word ```_ MISSISSIPPI```?

$11!/(1! times 4! times 4! times 2!) = 34650$

c. How many anagrams of ```_ MISSISSIPPI``` are there without any ```_ P```s adjacent?

$9!/(4! times 4!) = 630$ arrangements without ```_ P```s.

There are 10 gaps between each letter in these arrangements

$binom(10,2) = 45$ ways to fill the gaps with 2 ```_ P```s

$630 times 45 = 28350$

d. How many anagrams of ```_ MISSISSIPPI``` begin and end with ```_ S```?

$1 times 9!/(2! times 4!) times 1 = 7560$

e. Five married couples sit at a round table (two seatings are the same if one is a rotation of the other). In how many seatings does every person sit next to their own partner?

$(5-1)! = 4!$ arrangements of couples.

The five couples each have $2^5$ ways of sitting next to each other.

$4! times 2^5 = 768$ arrangements.

= TODO