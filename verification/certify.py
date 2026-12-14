"""Rational certificates for the numbers in the manuscript. No external packages.
No floating-point operations are used. Run with python verification/certify.py.
"""
from fractions import Fraction as F
from math import factorial as fac

if not __debug__:
    raise RuntimeError("Do not disable Python assertions.")
N = 30
GRID = 10**18

def down(q):
    return F(q*GRID//1, GRID)

def up(q):
    return -down(-q)

def output(label, lo, hi, digits=15):
    def display(i):
        a,b = divmod(abs(i), 10**digits)
        return ('-' if i<0 else '') + str(a) + '.' + str(b).zfill(digits)
    assert lo <= hi
    print(label, 'in ('+display(lo*10**digits//1-1)+', '+
          display(-(-hi*10**digits//1)+1)+')')

def tail(x,n,weighted=False):
    # Sum over m>n of x^m/m!, optionally multiplied by m.
    assert 0 <= x < n+1
    factor = (n+1) if weighted else 1
    return factor*x**(n+1)/fac(n+1)/(1-x/(n+1))

def exponential(x,n=N):
    s = sum(x**i/fac(i) for i in range(n+1))
    return s,s+tail(x,n)

def a(z,j):
    s = sum(z**k/(fac(k)*fac(k+j)) for k in range(N+1))
    return s,s+tail(z,N)

def dh(z):
    l,u = a(z,0)
    b,c = a(z,1)
    d,e = l-1,u-1
    return (d,e),(down(z*b/(2*e)),up(z*c/(2*d)))

def triangular(z,t,weighted):
    # n = k+j, j>=1. Tail <= sum_{n>N} [n] (t+z/t)^n/n!
    s = sum((j-1 if weighted else 1)*z**k*t**j/(fac(k)*fac(k+j))
            for k in range(N) for j in range(1,N-k+1))
    return s,s+tail(t+z/t,N,weighted)

def poisson_maximum():
    l,r = F('1.04663337047773'), F('1.04663337047775')
    for z,sign in [(l,1),(r,-1)]:
        (dl,du),(tl,tu) = dh(z)
        low = triangular(z,tl,False)[0]-du
        high = triangular(z,tu,False)[1]-dl
        output('R('+str(z)+')',low,high,17)
        assert low>0 if sign==1 else high<0
    # D and h are increasing. All coefficients of the weighted series are nonnegative.
    (dl,_),(tl,_) = dh(l)
    (_,du),(_,tu) = dh(r)
    ll,lu = down(l/tu), up(r/tl)
    ql = triangular(l,tl,True)[0]
    qu = triangular(r,tu,True)[1]
    assert dl>qu
    ml = (dl-qu)/exponential(tu+lu)[1]
    mu = (du-ql)/exponential(tl+ll)[0]
    output('z_*',l,r)
    output('t_*',tl,tu)
    output('lambda_*',ll,lu)
    output('M_*',ml,mu)
    assert F('1.66915251933') < ll < lu < F('1.66915251934')
    assert F('0.09515699297') < ml < mu < F('0.09515699298') < F('0.1')

def fixed_time():
    # A second expansion, directly in the two Poisson counts.
    x,t,n = F(16),F(21,5),100
    s = sum(t**i/fac(i)*sum((1-i+k)*x**k/fac(k) for k in range(i+1))
            for i in range(1,n+1))
    err = tail(x+t,n,True)
    assert s>err
    a,b = exponential(x+t,n)
    lo,hi = (s-err)/b,(s+err)/a
    output('y(21/5,16)',lo,hi)
    assert lo>F('0.000723')

def uniform():
    for root, left, right, is_peak in [
        ('omega','0.56714329040978','0.56714329040979',True),
        ('rho','1.17600194230685','1.17600194230687',False)]:
        l,r = F(left),F(right)
        el,eu = 1/exponential(l)[1],1/exponential(r)[0]
        if is_peak:
            assert el-l>0 and eu-r<0
            output('K',1-r-r*r/2,1-l-l*l/2)
        else:
            assert 1-1/exponential(l)[0]-l*l/2>0
            assert 1-1/exponential(r)[1]-r*r/2<0
            output('exp(-rho)',1/exponential(r)[1],1/exponential(l)[0])
        output(root,l,r)

if __name__=="__main__":
    poisson_maximum()
    uniform()
    fixed_time()
    print("All rational sign and enclosure checks passed.")
