# Formulas used in the code

- **Kravchuk polynomial** (Definition 2.1 in the paper):  
  $\Krav(a,b;n) = \displaystyle \sum_{j=0}^{a} (-1)^j \binom{b}{j} \binom{n-b}{a-j}$.

- **Creation rate** (Lemma 2.1): for diamond size $n \ge 1$, set $a = \frac{l+m+n-1}{2}$ and $b = \frac{l-m+n-1}{2}$.  
  If $l+m \equiv n-1 \pmod 2$ and $|l|+|m| \le n-1$, then  
  $\Cr(l,m;n) = 2^{-(n-1)} \Krav(a,b;n-1)\,\Krav(b,a;n-1)$, otherwise $\Cr(l,m;n)=0$.

- **Universal factor from the $1/4$-phenomenon** (Theorem 1.1):  
  $F(p,\alpha) = 2^{-4p-\alpha}\binom{2p-1}{p}^2$ so that  
  $\mathbb{P}(l,m;4p+\alpha) = \dfrac14 + F(p,\alpha)\, f_{l,m,\alpha}(p)$ when the parity constraint $l+m \equiv \alpha+1 \pmod 2$ is satisfied.

- **Center probabilities** (Propositions 4.1 and 4.2):
  - $\mathbb{P}(0,0;4p+1) = \dfrac14 + 2^{-4p}\binom{2p-1}{p}^2$,
  - $\mathbb{P}(0,0;4p+3) = \dfrac14$,
  - $\mathbb{P}(0,0;4p)=\mathbb{P}(0,0;4p+2)=0$ by parity.

- **Rational functions $f_{l,m,\alpha}(p)$ harvested from the article** (Section 1.3 example list):
  - $f_{0,0,1}(p)=f_{1,1,1}(p)=f_{2,0,1}(p)=2$  
  - $f_{1,-1,1}(p)=f_{0,-2,1}(p)=-2$  
  - $f_{0,0,3}(p)=f_{1,-1,3}(p)=f_{0,-1,2}(p)=f_{1,0,2}(p)=0$  
  - $f_{0,-2,3}(p)=-\dfrac{4(1+2p)^2}{(1+p)^2}$  
  - $f_{3,1,3}(p)=\dfrac{8(1+2p)}{1+p}$  
  - $f_{0,-4,1}(p)=-\dfrac{2(5+6p+3p^2)}{(1+p)^2}$  
  - $f_{0,-1,0}(p)=-1$  
  - $f_{2,3,2}(p)=\dfrac{4(-1+6p+8p^2)}{(1+p)(-1+2p)}$  
  - $f_{4,-3,0}(p)=\dfrac{1-3p-6p^2}{(1+p)(-1+2p)}$  
  - $f_{7,6,0}(p)=\dfrac{-90 + 441 p + 756 p^2 - 497 p^3 - 462 p^4 + 84 p^5 + 56 p^6}{(1 + p) (2 + p) (3 + p) (-5 + 2 p) (-3 + 2 p) (-1 + 2 p)}$

- **General $2\times 2$ square hole tilings** (Corollary 6.1): for $n=4p+\alpha$ the number of tilings with a hole centred at $(l,m)$ is
  \[
    2^{(4p+\alpha+1)(4p+\alpha)/2}\left(\frac18 + 2^{-4p-\alpha-2}\binom{2p-1}{p}^2 g_{l,m,\alpha}(p) + 2^{-8p-2\alpha}\binom{2p-1}{p}^4 h_{l,m,\alpha}(p)\right),
  \]
  where
  \[
  g_{l,m,\alpha}(p)=f_{l,m,\alpha}(p)+f_{-l,-m,\alpha}(p)+f_{-m,l,\alpha}(p)+f_{m,-l,\alpha}(p)
  \]
  and
  \[
  h_{l,m,\alpha}(p)=f_{l,m,\alpha}(p)f_{-l,-m,\alpha}(p)+f_{-m,l,\alpha}(p)f_{m,-l,\alpha}(p).
  \]

- **Central $2\times 2$ square hole counts** (Corollary 6.3):
  - For size $4p$: $2^{2p(4p+1)}\left(\dfrac18 + 2^{-4p}\binom{2p-1}{p}^2 + 2^{-8p+1}\binom{2p-1}{p}^4\right)$
  - For size $4p+1$: $2^{(2p+1)(4p+1)}\left(\dfrac18 + 2^{-4p}\binom{2p-1}{p}^2 + 2^{-8p+1}\binom{2p-1}{p}^4\right)$
