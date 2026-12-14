
#set document(title: "Peak spread in the Maki–Thompson model with random awareness")
#let ink = rgb("#172735")
#let teal = rgb("#006562")
#let small(content) = text(font: "Libertinus Serif", size: 9pt, fill: teal, content)
#set page(paper: "a4", margin: (x: 24mm, y: 24mm),
  header: block(width: 100%)[#small[PROBABILITY #h(5pt) / #h(5pt) STOCHASTIC PROCESSES] #h(1fr) #small[Research draft · 14 December 2026]
    #v(-5pt)
    #line(length: 100%, stroke: 0.55pt + teal)],
  footer: context [#line(length: 100%, stroke: 0.45pt + luma(190))
    #v(-3pt)
    #small[Peak spread with random awareness] #h(1fr) #small[#counter(page).display("1")]])
#set text(font:"Libertinus Serif", size:11.4pt, lang:"en", fill:ink)
#set par(justify:true,leading:0.62em,spacing:0.77em)
#set heading(numbering: "1.")
#show heading.where(level: 1): it => block(above: 12pt, below: 9pt)[#text(size: 16pt, fill: teal, weight:"bold")[#counter(heading).display("1.") #h(3pt) #it.body]]
#show math.equation.where(block: true): set block(above:0.66em,below:0.66em)
#show link: set text(fill:teal)
#let th(s) = text(weight:"bold", fill:teal, s)
#let E = math.bb("E")
#let P = math.bb("P")
#let ind = math.bb("1")
#let Pois = math.op("Pois")
#let Var = math.op("Var")
#let Cov = math.op("Cov")
#let const = math.op("const")
#let title(s) = text(size:23pt,weight:"bold",fill:ink,s)
#let fin = box(stroke:0.55pt + ink, width:6pt,height:6pt)
#let refone = [\[1\]]
#let reftwo = [\[2\]]
#title[Peak spread in the Maki–Thompson model \ with random awareness]
#v(8pt)
#small[POISSON OPTIMIZATION AND UNIFORM THRESHOLD LIMITS]
#v(6pt)
#block(inset: (left: 11pt,right:9pt, y:7pt),stroke:(left: 1.7pt+teal))[
  *Abstract.* How large can the fraction of active spreaders become when the number of contacts needed for activation is random? We answer two questions posed in the preprint of Coletti, Luiz and Rada. For Poisson thresholds the limiting peak is strictly unimodal in the mean, with a unique maximizer near $1.66915252$ and maximum below $0.095157$. For thresholds uniform on $0, dots, k$, $k>=1$ we obtain the leading constant in the decay of the peak and the limiting ignorant fraction. A representation by independent Poisson clocks gives a proof for a single initial spreader and identifies distinct limits when $k$ grows with the population.
]

= The questions and the main results

In a homogeneously mixed population, a spreader tells the rumor to one other person at a time. A listener may need several contacts to start spreading. A contact with a person who has left the listener classes silences the initiating spreader. In the random-awareness model of Coletti, Luiz and Rada (CLR) #refone, an independent threshold $L$ specifies the response of each initially ignorant person. A positive value $j$ triggers spreading on the $j$th contact. A zero threshold means permanent refusal on the first contact.

Start with one spreader and $n-1$ ignorant individuals. Write $M$ for the limit in probability of the largest fraction of simultaneous spreaders as $n$ tends to infinity at fixed threshold law. The peak in the classical case $L=1$ is $1-log 2$ #reftwo. Rada et al. \[3\] study the final size for a fixed repetition threshold. CLR give implicit equations for the random-awareness peak. Sections 3.1 and 3.3 of their preprint ask about its dependence on the distribution parameters. In particular, uniqueness in the *mean* is a separate question from uniqueness in *time*.

#th[Theorem 1 (Poisson law).] If $L$ has law $Pois(lambda)$, $lambda>0$, then $M(lambda)$ is strictly increasing up to a unique $lambda_*$ and strictly decreasing thereafter. In particular,
$ 1.66915251933 < lambda_* < 1.66915251934, quad
 0.09515699297 < M(lambda_*) < 0.09515699298. $

#th[Theorem 2 (uniform law).] For $L$ uniform on $0,dots,k$, $k>=1$, let $M_k$ denote the peak and $X_k$ the limiting fraction still ignorant at extinction. Then
$ (k+1) M_k -> K := 1-omega-omega^2/2, quad X_k -> e^(-rho), $
where $omega=e^(-omega)$ and $rho>0$ solves $1-e^(-rho)=rho^2/2$. Thus $K approx 0.272030954$ and $e^(-rho) approx 0.308509716$.

#v(3pt)
#image("research/peaks.svg", width:100%, alt:"The Poisson peak reaches its maximum just before mean two. The rescaled uniform peaks approach 0.27203 from below.")
#v(-5pt)
#text(size:9.5pt)[*Figure 1.* Numerical solutions of the drift equation in Section 2. The marked point is the optimizer in Theorem 1. The dashed horizontal line is the limiting constant in Theorem 2.]

#pagebreak()

= A clock representation

All times below refer to accelerated contact time. Under the rate convention of #refone, the contact clock advances at speed $Y$ when $Y>0$ people are spreading. This change preserves the ordered states, peak height and terminal population counts.

Let $p_j=PP(L=j)$. Use the listener transitions of #refone, in which the first contact produces exactly one of refusal, immediate activation or continued listening, with probabilities $p_0,p_1,1-p_0-p_1$. On contact $j>=2$, conditional on still listening, the probability of activation is $p_j/PP(L>=j)$ whenever the denominator is positive. In particular the generic continuation row in (4) of the preprint is used only from the second contact onwards to avoid counting the first-contact transition twice. The conditional rules are realized by drawing the threshold at time zero and revealing only its observed consequences.

Give each of the $m=n-1$ initially ignorant people an independent rate-one Poisson clock $N_i$ and an independent copy $L_i$ of $L$. For nonnegative integers $j,r$ define
$ g_j (r) &= ind_(1<=j<=r) - (r-max(1,j))_+
  = (1+j-r) ind_(r>=j, r>=1), \
  Z_n (t) &= 1+sum_(i=1)^m g_(L_i)(N_i (t)), quad
  sigma_n = inf {t>=0 : Z_n (t)=0}. $ <clock>

#th[Lemma 3.] Up to $sigma_n$, $Z_n$ has the law of the accelerated spreader count. The number still ignorant at that time is $sum_i ind_(N_i (sigma_n)=0)$.

*Proof.* Each clock ring at a listener advances its state and adds one spreader precisely when it triggers activation. After the target leaves the listener classes, each further ring subtracts one spreader. If there are $u$ listeners, these latter rings have total rate $n-1-u$. This is exactly the nonlistener rate after dividing the original transition rates by the number of spreaders. The missing clock accounts for the initiating spreader, who cannot contact itself. Its identity is immaterial to these aggregate rates. All $u$ listeners have clocks because the seed never becomes a listener. An ignorant person has had no rings. #fin

Continue the sum after its first zero only as an auxiliary process. With $N_t$ a rate-one Poisson count independent of $L$, define $y(t)=EE g_L (N_t)$. Differentiation of Poisson probabilities gives
$ y'(t) &= PP(L=N_t+1)-PP(L<=N_t,N_t>=1) \
 &= e^(-t) (p_1+sum_(r>=1) (p_(r+1)-sum_(j=0)^r p_j) t^r/(r!)). $ <drift>
Indeed the forward difference in $r$ is the difference of the corresponding indicators. For $r>=1$, a person with $r$ contacts remains a listener precisely if $L>r$, and the next contact converts them precisely if $L=r+1$. Consequently the coefficient $PP(L>r)+p_(r+1)-1$ is the same as in the peak equation of Remark 2 of #refone, after expanding the constant term $-1$ in the Poisson basis. The case $r=0$ gives $p_1$ separately. Integrating from zero recovers the limiting curve of that remark. Integrability and termwise differentiation on compact intervals follow from $abs(g_j (r))<=r$.

If $p_1>0$ and the coefficients in parentheses change sign once from positive to negative, ignoring zeros, then $y$ has one simple critical point $m_p>0$ and one positive zero $tau_p>m_p$. To see simplicity, divide the parenthesis by $t^d$ with $d$ halfway between the last positive and first negative indices. The derivative of the quotient is strictly negative on $t>0$. Moreover $y'(t)->-1$ by the probability formula. Section 7 proves that the stopped peak and ignorant fraction converge to $y(m_p)$ and $e^(-tau_p)$, including control near time zero.

#pagebreak()

= The Poisson optimization problem

Write $y(t,lambda)$ for the curve associated with $L tilde.op Pois(lambda)$. First, the one-change criterion of Section 2 holds for every $lambda>0$. Indeed, for $r>=1$ the reciprocal of the ratio $p_(r+1)/sum_(j=0)^r p_j$ equals
$ sum_(u=1)^(r+1) ((r+1)!)/((r+1-u)! lambda^u). $
It increases strictly to infinity. The constant coefficient of the drift series is always positive. Thus the peak time $m(lambda)$ exists, is unique and depends smoothly on $lambda$ by the implicit function theorem.

Put $z=lambda t$ and introduce entire series with positive coefficients,
$ A_j (z)=sum_(k>=0) z^k/(k! (k+j)!), quad A=A_0, quad B=A_1, quad D=A-1, $
$ C(z,t)=sum_(j>=1)t^j A_j (z), quad Q(z,t)=sum_(j>=1)(j-1)t^j A_j (z). $
Here $A'_j=A_(j+1)$ and $A_j=(j+1)A_(j+1)+z A_(j+2)$. Grouping by the difference $N_t-L$ gives, with $S=e^(lambda+t)$,
#math.equation(block:true,numbering:"(1)")[$
  S y &= D-Q, quad S y_t = lambda B-D-C, \
  S y_lambda &= C-D.
$]
Indeed, for $j>=0$ we have
$ S PP(N_t-L=j)=sum_(k>=0) (lambda^k t^(k+j))/(k! (k+j)!)=t^j A_j (z), $
while $S PP(L-N_t=1)=lambda B$. In the height formula the zero-difference events contribute $D$, since $(N_t,L)=(0,0)$ is excluded. For the last identity the forward difference $g_(j+1)(r)-g_j (r)$ is $ind_(j<r)-ind_(j=r,r>0)$. Differentiating in $lambda$ is justified by the same Poisson forward difference rule as for $t$. These series and their derivatives converge locally uniformly, as follows either from the factorial denominators or the two Poisson laws.

#th[Reduction to one variable.] Define
$ mu(z)=z B(z)/D(z), quad h(z)=mu(z)/2, quad R(z)=C(z,h(z))-D(z). $
For fixed $z>0$, the peak equation, multiplied by $t/D$, reads
$ mu(z)=t(1+C(z,t)/D(z)). $
The right side increases strictly from zero to infinity, giving a unique time $T(z)$. At $t=h(z)$ the right side minus the left side is $h R/D$. Thus $R>0$ implies $T<h$ and $C(z,T)>D$, with reversed inequalities for $R<0$. Equality corresponds exactly to stationarity of the peak height.

To check orientation, $lambda mapsto z=lambda m(lambda)$ is a continuous bijection of the positive half-line onto itself. For any $z>0$, setting $lambda=z/T(z)$ makes $T(z)$ a critical time and hence the unique peak time. Conversely every peak time obeys the displayed equation and must equal $T(z)$ for its value of $z$. For $0<lambda<=1$, keeping only the constant and linear terms of the drift series gives $m(lambda)<=lambda/(1+lambda-lambda^2/2)$, since every omitted coefficient is negative. Hence $z->0$ as $lambda$ decreases to zero, proving that the bijection is increasing. By (1) the sign of $M'(lambda)=y_lambda (m(lambda),lambda)$ is exactly the sign of $R(z)$ in this order.
#pagebreak()

= The single crossing

#th[Lemma 4.] For $z>0$,
$ 0<mu' = A/D - mu^2/z <= 1/4, quad
1+z/(4+z/3) <= mu <= 1+z/4. $
Moreover $r_j=A_(j+1)/A_j$ decreases strictly in $j$ at fixed $z$.

*Proof.* Put mass $z^i/((i!)^2 D)$ at each $i>=1$ and call the resulting variable $I$. Then $EE I=mu$ and $z mu'=Var(I)>0$. The displayed formula for $mu'$ follows by differentiating $z B/D$ and using $(z B)'=A$. Shifting indices gives
$ mu-1=z EE w(I), quad w(i)=i/(i+1)^2. $
Since $w$ is decreasing for $i>=1$, $z (EE w(I))'=Cov(I,w(I))<=0$, by pairing two independent copies. Thus $mu'<=EE w(I)<=1/4$. For the reverse estimate put $l=i-1>=0$. The inequality $w(i)>=1/4-(i-1)/12$ is equivalent to $l^3+l^2+4l>=0$. Taking expectations and rearranging gives the lower bound. Finally,
$ z r'_j=1-(j+1)r_j-z r_j^2. $
At zero $r_j (0)=1/(j+1)$. At any first contact of $r_j$ with $r_(j+1)$ the derivative of their difference would be $r_j/z>0$, impossible for a first contact from above. #fin

#th[Proof of Theorem 1.] First exclude $z>=4/3$. The quantity
$ U=h(B/D+r_1)=mu^2/(2z)+A/(2D)-mu/(2z) $
is strictly below one there. Indeed for $4/3<=z<=2$ we have $r_1<1/2$ by the series. Thus
$ U < (1+z/4)^2/(2z)+(1+z/4)/4 = 1/(2z)+1/2+(3z)/32 <= 1, $
where the last inequality is $(3z-4)(4-z)>=0$. For $z>=2$, Lemma 4 gives $U < A/D - B/(2D) <=1$ since $B>=1+z/2$. In both ranges $h r_1<1$. The successive terms in $C(z,h)$ have ratio at most $h r_1$, so
$ C(z,h) <= h B sum_(j>=0)(h r_1)^j = (h B)/(1-h r_1)<D. $

Now $R(0+) = e^(1/2)-1>0$. At a zero with $0<z<4/3$, use $C_z=C/t-B$ and $C_t<=A+C$, the latter from $j A_j<=A_(j-1)$. Substituting $C=D$ gives
$ (z R')/D &<= (2z)/mu - 2mu + z (2+1/D) mu'/2 \
 &<= (2z)/(1+2z/9) - 15/8 - (7z)/36 <0. $
Here $D>=z$ and $mu>=1+2z/9$ on this interval. The last strict sign follows from $1215-900z+28z^2>0$ after clearing denominators. We have a positive sign near zero and a negative sign at $4/3$. All zeros are isolated and lie in a compact subinterval of $(0,4/3)$, hence there are finitely many. Two consecutive zeros cannot both cross downwards. This proves uniqueness. Section 3 now proves strict unimodality. Section 9 supplies the numerical enclosures. #fin

#pagebreak()

= Large Poisson means

At large $lambda$ the two terms in the height formula (1) nearly cancel. We give its first nonzero term.

#th[Proposition 5.] As $lambda->infinity$, with $tau(lambda)$ the first positive zero,
$ m(lambda)=lambda/4+1/4+o(1), quad tau(lambda)=lambda/4+5/4+o(1), $
$ M(lambda) tilde.op (8e^(1/4))/sqrt(2 pi) lambda^(-3/2) e^(-lambda/4). $

*Proof.* Set $s=sqrt(lambda t)$ and $r=t/s$. Write $J_j (s)=s^j A_j (s^2)$. Expanding $exp(s e^(i theta)) exp(s e^(-i theta))$ into absolutely convergent series and taking Fourier coefficients yields
$ J_j (s)=1/pi integral_0^pi e^(2s cos theta) cos(j theta) dif theta. $
With $u=sqrt(s) theta$, dominated convergence gives
$ J_0 (s) tilde.op e^(2s)/sqrt(4 pi s), quad
 s(1-(J_j (s))/(J_0 (s))) -> j^2/4. $
Indeed, after removing $e^(2s)$ the integrand is bounded by $exp(-4u^2/pi^2)$, and $s(1-cos(j theta))<=j^2 u^2/2$. The limiting weight is $e^(-u^2)$, whose normalized second moment on the positive half-line is $1/2$. This also bounds the rescaled difference by a constant times $j^2$ for all $j$ and $s>=1$.

Take $t=lambda/4+b$ for bounded $b$. Then $r=1/2+b/(2s)+O(s^(-2))$ and $t^j A_j=r^j J_j$. In the following expansions $A=J_0 (s)$. The preceding bound permits termwise limits uniformly on compact $b$-intervals, since eventually $r<=3/4$ and polynomial multiples of $(3/4)^j$ are summable.
$ C/A &= r/(1-r) - 6/(4s) + o(s^(-1)), quad
 Q/A = r^2/(1-r)^2 - 20/(4s) + o(s^(-1)), \
 (lambda B)/A &= 1/r (1-1/(4s))+o(s^(-1)). $
For clarity, the first expansion follows by subtracting the geometric series and writing
$ s(C/A-r/(1-r)) = sum_(j>=1) r^j s (J_j/J_0-1) -> -1/4 sum_(j>=1) j^2 2^(-j) =-6/4. $
The second inserts the factor $j-1$ in this calculation and uses $sum_(j>=1)(j-1)j^2 2^(-j)=20$. Both sums follow by applying $x dif/(dif x)$ repeatedly to the geometric series. The third uses $(lambda B)/A=J_1/(r J_0)$. Also $D/A=1+o(s^(-1))$. The identities in (1) therefore give
$ (s S y_t)/A -> 1-4b, quad (s S y)/A -> 5-4b. $
Bracketing each zero by fixed $b$ values on either side of its limit proves both time formulas by uniqueness. At the peak, $s tilde.op lambda/2$ and $2s-lambda-t=-lambda/4+1/4+o(1)$. Substitution into $y tilde.op 4 A/(s S)$ proves the claim. #fin

#v(5pt)
#th[Numerical check.] At $lambda=16,32,64,128$, evaluation of the drift and its integral gives ratios of the peak to the leading term of approximately $0.617,0.756,0.857,0.922$, respectively. The equivalent can substantially overestimate the peak for moderate means. Section 9 uses a direct bound at $lambda=16$.

#pagebreak()

= Uniform and zeta thresholds

#th[Proof of Theorem 2.] Write $F_k=(k+1)y_k$. In Section 2 the constant coefficient for $F'_k$ after removing $e^(-t)$ is 1. For $1<=r<k$ the coefficient of $t^r/r!$ is $-r$, and for $r>=k$ it is $-(k+1)$. This includes $k=1$, for which the first range is empty. In particular the unique peak and positive zero exist, and
$ F'_k (t)=e^(-t)-t+e^(-t)sum_(r>=k)(r-k-1)t^r/(r!). $
For each $T>0$ the absolute error from $e^(-t)-t$ on $[0,T]$ is at most
$ sum_(j>=0)(j+1)T^(k+j)/((k+j)!) <= (1+T)e^T T^k/(k!). $
The bound follows by setting $r=k+j$ and using $(k+j)!>=k! j!$. As $F_k (0)=0$, we have local uniform convergence, also of the first derivative, to
$ F(t)=1-e^(-t)-t^2/2. $
The derivative of $F$ decreases strictly from one to minus infinity, vanishing at $omega$. The positive zero $rho$ of $F$ lies strictly to the right of $omega$. Both roots are simple. Fix $T>rho$. For all large $k$ the roots of $F'_k$ and the positive roots of $F_k$ lie in small neighborhoods of those of $F'$ and $F$ by sign bracketing. Applying the mean value theorem to $F'$ and $F$ on the respective neighborhoods gives
$ m_k=omega+O_T (T^k/(k!)), quad tau_k=rho+O_T (T^k/(k!)). $
The same order of error holds for $F_k (m_k)-K$ and $e^(-tau_k)-e^(-rho)$. This proves the stated limits with factorial accuracy for the scaled quantities. #fin

#th[Proposition 6 (zeta law).] If $p_0=0$ and $p_j=j^(-a)/zeta(a)$ for $j>=1$, $a>1$, the peak increases strictly with $a$ to $1-log 2$. The final ignorant fraction tends to the smaller solution of $x=e^(-2(1-x))$.

*Proof.* Every nonconstant coefficient of the drift series is negative. At $t=1$, the first three terms in parentheses sum to $(p_2 + p_3-p_1)/2<0$, since $2^(-a)+3^(-a)<1$. Hence every peak time lies in $(0,1)$. For such $t$ the forward difference in the threshold of $EE g_j (N_t)$ is $PP(N_t>j)-PP(N_t=j)<0$ for $j>=1$. In fact the tail divided by the point mass is at most $sum_(u>=1)1/((u+1)!)=e-2<1$.

To compare two exponents $a_2>a_1$, write $p_j^((i))$ for their respective masses. The ratio
$ p_j^((2))/p_j^((1)) = zeta(a_1)/zeta(a_2) j^(-(a_2-a_1)) $
decreases strictly with $j$ and crosses one. The positive differences $p_j^((2))-p_j^((1))$ therefore occur before the negative ones. Since they sum to zero, weighting by the strictly decreasing $EE g_j (N_t)$ gives a strictly positive sum. Comparing at the old peak time proves strict increase. As $a->infinity$, mass concentrates at one. The curves converge locally uniformly to $2(1-e^(-t))-t$ by $abs(g_j (N_t))<=N_t$. Its peak is at $log 2$, and bracketing its positive zero gives the claimed limit. #fin

#pagebreak()

= Starting from one spreader

A uniform approximation on compact time intervals alone cannot rule out early extinction because the limiting curve starts at zero. We supply a direct argument that also allows the threshold law to vary.

#th[Theorem 7.] Write $H_n$ for the maximum count up to $sigma_n$, $T_n$ for its first attainment time and $U_n$ for the terminal fraction ignorant. Consider either
#v(-4pt)
+ a fixed law as at the end of Section 2, with $p_1>0$, $b=1$ and $f=y$, or
+ the uniform law with $k=k_n->infinity$, $b=1/(k+1)$ and $f=F$ from Section 6.

If $a_n=(n-1)b->infinity$, let $t_0$ be the unique maximizer of $f$ and $v$ its positive zero. Then, in probability,
$ (H_n/a_n,T_n,sigma_n,U_n) -> (f(t_0),t_0,v,e^(-v)). $

*Proof.* Write $a=a_n$ and use the unstopped sum $Z_n=1+B_n-D_n$, separating activations and subsequent losses as in Lemma 3. Both counts are nondecreasing. At each potential ring with $r$ previous contacts, the activation probability averaged over the independent threshold is at most $b$. The loss probability is at most $b(r+1) ind_(r>=1) <= 2b r$. Thus the mean increments per unit time of $B_n,D_n$ are bounded by $a,2 a t$, respectively, using $EE N_t=t$. In particular $EE D_n (t)<=a t^2$.

On $[0,T]$ each individual's contributions are bounded by $N_i (T)$ and vanish unless $L_i<=N_i (T)$. Each has second moment at most $b E[N_T^2 (N_T+1)]$. Independence gives variance $O_T (a)$ for each sum at fixed times. Chebyshev's inequality on a finite mesh, followed by monotonicity and the mean increment bounds between mesh points, gives uniform convergence in probability of $(B_n-EE B_n)/a$ and $(D_n-EE D_n)/a$ to zero. Thus $Z_n/a->f$ locally uniformly in probability by Section 6 and the definition of $y$.

For $u=a^(-2/3)$ the probability of any loss up to time $u$ is at most $a u^2$. For $u<=t<=delta<1$, $B_n (t)$ dominates the count with $L_i=1$ and $N_i (t)>=1$, a binomial variable of mean at least $c a t$ for a fixed $c>0$ since $p_1/b$ is bounded below. By Chebyshev and Markov, respectively,
$ PP(B_n (t)<(c a t)/2) <= 4/(c a t), quad
 PP(D_n (2t)>=(c a t)/2) <= (8t)/c. $
Outside these two events the process stays positive throughout $[t,2t]$. Summing over $t=2^j u<=delta$, $j>=0$, bounds early extinction by $a u^2+O(1/(a u)+delta)$. Letting $n$ grow and then $delta$ decrease excludes premature stopping.

On compact subintervals of $(0,v)$ the limit is positive, and just after $v$ it is negative. Unit jumps and the bounds above give $sigma_n->v$. Uniform convergence and the strict maximum give the peak claims. The fraction of clocks with zero rings converges to $e^(-t)$ at every fixed time. Squeezing at $v plus.minus epsilon$ gives the claim for $U_n$. #fin

#v(6pt)
#th[Implication for the order of limits.] For a fixed law, $a_n/n->1$ and the theorem justifies the definition of the peak on page 1. In the growing uniform case, for every $k_n=o(n)$ tending to infinity the peak divided by $(n-1)/(k_n+1)$ converges to $K$. This establishes the same constant as in the iterated limit of Theorem 2. The argument requires sufficiently many individuals per threshold value to make the relative fluctuations vanish. The next section treats the complementary scales.

#pagebreak()

= When only a few people have small thresholds

The uniform model has two other regimes, in which the peak count remains of order one. Keep $k=k_n->infinity$ and $a_n=(n-1)/(k+1)$.

#th[Theorem 8.] If $a_n->alpha in (0,infinity)$, take independent $W_j tilde.op Pois(alpha)$ for $j>=0$, and independent rate-one Poisson clocks $N_(j,l)$ independent of the $W_j$. Define
$ Z_alpha (t)=1+sum_(j>=0)sum_(l=1)^(W_j) g_j (N_(j,l)(t)). $
Stop at the first zero $sigma_alpha$ and denote the peak up to that time by $H_alpha$. Then $(H_n,sigma_n)$ converges in distribution to $(H_alpha,sigma_alpha)$, with $H_alpha$ nonconstant. If $a_n->0$, then $PP(H_n=2)->1$ and $a_n sigma_n$ converges in law to a mean-one exponential.

*Proof for positive $alpha$.* On $[0,T]$ the expected number of clocks above threshold index $J>=1$ that reach their threshold is bounded by
$ a_n sum_(j>J)PP(N_T>=j)=a_n EE (N_T-J)_+, $
and likewise with $alpha$ for the limit. This tends to zero uniformly for all large $n$ as $J$ increases, and guarantees local finiteness. For fixed $J$ the counts at indices $0,dots,J$ are multinomial rare cells with probabilities $1/(k+1)$. Their mass at each fixed vector tends by the factorial formula to the product of the corresponding Poisson masses. On a countable space this implies total variation convergence by restricting to a finite set of arbitrarily high limiting mass. Attaching identical independent clocks given equal counts couples the truncated paths. The tail bound extends total variation convergence to full paths on each compact interval.

Independence and the moments of a Poisson sum give
$ EE Z_alpha (t)=1+alpha F(t), quad
 Var(Z_alpha (t))=alpha sum_(j>=0) EE [g_j (N_t)^2] <=alpha E[N_t^2 (N_t+1)]. $
For the mean, sum over $j$ using the uniform limit in Section 6 and absolute convergence. The mean is negative of order $t^2$ for large $t$, and variance is $O(t^3)$. Thus $PP(sigma_alpha>t)<=PP(Z_alpha (t)>0)->0$. Compact path convergence now gives convergence of the stopped pair by truncating at $T$ and sending $T$ to infinity.

In fact
$ PP(H_alpha=1)=1-integral_0^infinity alpha exp(-alpha [t+1-(1+t)e^(-t)]) dif t. $
Before the first activation, only a zero-threshold clock can cause a loss by ringing twice. The probability of no activation by $t$ in the auxiliary process is $exp(-alpha sum_(j>=1)PP(N_t>=j))=e^(-alpha t)$ by Poisson thinning. Independently, the probability of no second ring in the zero class is $exp(-alpha PP(N_t>=2))$. Integrating against the first activation density gives the formula, strictly between zero and one.

*Proof for $alpha=0$.* Let $S_i$ be clock $i$'s time to reach $max(1,L_i)$ and let $S$ be the earliest such time. The common distribution function is
$ G(t)=(1-e^(-t)+EE min(N_t,k))/(k+1), quad G'(t)<=2/(k+1). $
At $t=x/a_n$ for fixed $x>0$, $t/k->0$ and $EE (N_t-k)_+ <= EE N_t^2/k=o(t)$. Thus $(n-1)G(t)->x$ and $PP(a_n S>x)->e^(-x)$.

#pagebreak()

Put $m=n-1$. For any fixed $d>0$, the probability that another response time falls within $d$ of the first is at most
$ m(m-1) integral_0^infinity (1-G(s))^(m-2) (G(s+d)-G(s)) dif G(s) <=2a_n d. $
Also $PP(exists i:L_i=0)<=a_n$. With high probability the first response adds a spreader. The next two rings of this responding clock occur after a total additional time distributed as a sum of two independent mean-one exponentials, by the strong Markov property. Taking $n$ large and then $d$ large shows that both precede any other response with probability tending to one. They lower the count from two to zero. This proves both claims. #fin

= Numerical certificates and scope

The following bounds use rational arithmetic. They are independent of the proof of uniqueness. Let $z_-=1.04663337047773$ and $z_+=1.04663337047775$. The script #raw("verification/certify.py") gives
$ R(z_-)> 10^(-14), quad R(z_+) < -4 times 10^(-15), quad
 0.62704477772 < h(z_*) < 0.62704477773. $
Here $z_*$ is the unique zero. To reproduce the bounds, truncate $A_j$ after index 30 and the triangular sums $C,Q$ at $k+j<=30$. For $0<=x<N+1$, set
$ V_N (x)=x^(N+1)/((N+1)!) (1-x/(N+1))^(-1). $
The exponential tail after index $N$ is bounded by $V_N (x)$ and its index-weighted version by $(N+1)V_N (x)$, by geometric comparison. For $A_j$ take $x=z$. Grouping a triangular sum by $u=k+j$, its unweighted row is bounded by $(t+z/t)^u/u!$ and the weighted one by $u$ times that value. Use $x=t+z/t$ accordingly. Positivity permits endpoint bounds for $D,C,Q$. Round bounds for $h$ outwards to multiples of $10^(-18)$. Lemma 4 bounds $h(z_*)$ by its endpoint values. Substituting into $lambda_*=(z_*)/h(z_*)$ and $M=(D-Q)/S$ yields Theorem 1.

#th[A numerical discrepancy.] Table 1 of arXiv:2508.07099v1 lists $0.000716$ for the peak at $lambda=16$. Direct summation of $EE g_L (N_t)$ at $t=21/5$ gives
$ 0.00072304935758 < y(21/5,16) < 0.00072304935760. $
For this check truncate at $N_t<=100$. The unnormalized error is bounded by $101 V_(100) (16+21/5)$ since $abs(g_j (u))<=u$. Even this one time exceeds the tabulated peak. By Section 2 the positive value is before extinction. This comparison is specific to the preprint and its standard-configuration equations.

#th[Reproducibility.] Run #raw("python verification/certify.py") for rational bounds and #raw("python verification/diagnostics.py") for the independent floating-point drift calculation, both from the project root. The Lean supplement verifies eight discrete and algebraic lemmas. The analytic and probabilistic proofs are given in the text.

#v(3pt)
#th[References]

#set text(size:10.2pt)
#refone C. F. Coletti, D. A. Luiz and A. Rada. The Maki–Thompson model with random awareness. _J. Stat. Mech. Theory Exp._ (2026), 053402. #link("https://doi.org/10.1088/1742-5468/ae69b9")[doi:10.1088/1742-5468/ae69b9]. Question locations and equation numbers refer to #link("https://arxiv.org/abs/2508.07099v1")[arXiv:2508.07099v1] (2025).

#reftwo E. Lebensztayn and P. M. Rodriguez. The maximum proportion of spreaders in stochastic rumor models. #link("https://arxiv.org/abs/2507.07914")[arXiv:2507.07914] (2025).


\[3\] A. Rada, C. F. Coletti, E. Lebensztayn and P. M. Rodriguez. The role of multiple repetitions on the size of a rumor. #link("https://arxiv.org/abs/2006.07992")[arXiv:2006.07992] (2020).
