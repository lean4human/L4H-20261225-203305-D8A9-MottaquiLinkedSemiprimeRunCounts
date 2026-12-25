# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting linked triples of consecutive semiprimes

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
