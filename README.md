# Counting linked triples of consecutive semiprimes

## Original statement

A semiprime is a product of two primes, which may coincide. For a positive integer $r$, let $R(r)$ mean that $r^2$, $r^2+1$ and $r^2+2$ are all semiprimes. Call $r$ a starting prime if it is prime, $R(r)$ holds and there is a positive integer $s$ with $3s=r^2+2$ and $R(s)$. Call $s$ its successor.

The first thirty starting primes in increasing order are

$4021, 6829, 9151$  
$104851, 376759, 474319$  
$659231, 1473569, 1495631$  
$1862381, 2468789, 2825759$  
$2841851, 2932271, 3043379$  
$3228829, 3791069, 4802599$  
$4982209, 5916179, 5975441$  
$6206839, 6360191, 6549901$  
$6613031, 6851791, 7075259$  
$7105159, 7310899, 7685729$

Let $C(k)$ count starting primes strictly less than $10^k$. Then $$(C(4),\ldots,C(10))=(3,3,7,36,122,592,3339).$$

The starting primes $r<10^{10}$ whose successor $s$ is also a starting prime are exactly $449014681$, $7470588989$, $8105477599$ and $8888912701$. In each case the successor of $s$ is not a starting prime.

## Source or original work

Mottaqui Karim gave the counts and the chain data for runs defined by Zak Seidov. YevhenDiachenko0 and absane contributed successive verifications of one example to Open Math Agents.

## Definitions and assumptions

Only $r$ is bounded. The successor and subsequent values need not lie below $10^{10}$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Mottaqui Karim on linked runs of three consecutive semiprimes

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A398/A398403.seq

Paper 6b2e98a8fe0c2a492dda8e1f / 5 / root

SHA-256: 13936c3298c1a31684cc542bcb2786dea0129b692af32ed2502309dcf3736081

Mottaqui Karim, OEIS A398403, revision twelve, lines two to six, initial terms and rule, and lines nine and ten, chain lengths and counts.

%S A398403 4021,6829,9151,104851,376759,474319,659231,1473569,1495631,1862381,
%T A398403 2468789,2825759,2841851,2932271,3043379,3228829,3791069,4802599,
%U A398403 4982209,5916179,5975441,6206839,6360191,6549901,6613031,6851791,7075259,7105159,7310899,7685729
%N A398403 Primes r such that r and (r^2+2)/3 are both terms of A179502.
%C A398403 For each term r, s = (r^2+2)/3 is itself a term of A179502, so both r^2, r^2+1, r^2+2 and s^2, s^2+1, s^2+2 form runs of three consecutive semiprimes.
%C A398403 For r in A179502, let p = (r^2+1)/2. Then p is never a term of A179502, i.e., p^2, p^2+1, p^2+2 are never three consecutive semiprimes. Proof: for p to be a term, q = (p^2+2)/3 would have to be prime. We show q is always the product of two integers greater than 1. Expanding p^2+2 = ((r^2+1)/2)^2 + 2 gives 4*(p^2+2) = r^4+2r^2+9 = (r^2+3)^2 - (2r)^2 = ((r+1)^2+2)*((r-1)^2+2). Since r is odd, (r+1)^2+2 and (r-1)^2+2 are each 2 times an odd number, so A = ((r+1)^2+2)/2 and B = ((r-1)^2+2)/2 are integers. Dividing both sides by 4 = 2*2 gives p^2+2 = A*B, so q = A*B/3. Since 3 does not divide r, it divides exactly one of r-1 and r+1; call the other one m. Then m^2 == 1 (mod 3), so m^2+2 == 0 (mod 3), which puts the factor 3 into exactly one of A and B. For r >= 5, A >= 19 and B >= 9, so after dividing that factor by 3, both factors of q are still greater than 1. Hence q is not prime and p is not a term of A179502.
%C A398403 In contrast, s^2+1 = ((r^2+2)/3)^2 + 1 and s^2+2 = ((r^2+2)/3)^2 + 2. Expanding gives 9*(s^2+1) = r^4+4r^2+13 and 9*(s^2+2) = r^4+4r^2+22. Both are irreducible polynomials in r, so no such factorization rules out s. The terms of this sequence show that s can indeed be a term of A179502.
%C A398403 Terms r such that s is also a term of this sequence (chains of three square sandwiches) begin 449014681, 7470588989, 8105477599, 8888912701. These are the only ones below 10^10, and none of them extends to a chain of four.
%C A398403 Number of terms < 10^k for k = 4..10: 3, 3, 7, 36, 122, 592, 3339.
