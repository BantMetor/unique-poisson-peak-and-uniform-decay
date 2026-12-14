"""Independent floating-point checks. Only Python's standard library is used.
Evaluate the original drift via the threshold pmf, then integrate its series.
These tests are not used as proofs. Run with Python 3.10+.
"""
import math as m

def root(f, a, b):
    assert f(a) * f(b) <= 0
    sign = 1 if f(a) > 0 else -1
    for _ in range(72):
        t = (a+b)/2
        if sign*f(t) > 0:
            a = t
        else:
            b = t
    return (a+b)/2

def poisson(j, x):
    if not x:
        return float(j == 0)
    return m.exp(-x+j*m.log(x)-m.lgamma(j+1))

def original(lam=None, k=None):
    assert (lam is None) != (k is None)
    n = 340
    p = [poisson(j, lam) if lam is not None else float(j<=k)/(k+1)
         for j in range(n+1)]
    # a_j are the exponential generating coefficients of exp(t) y'(t).
    a = [p[1]]+[p[j+1]-m.fsum(p[:j+1]) for j in range(1,n)]
    # The integral has coefficients b_{j+1}=a_j+b_j, b_0=0.
    b = [m.fsum(a[:j]) for j in range(n)]
    def eval_series(t, coeff):
        acc = 0.0
        for j in range(n-1,0,-1):
            acc = (acc+coeff[j])*t/j
        return (coeff[0]+acc)*m.exp(-t)
    peak = root(lambda t:eval_series(t,a), 0, (lam or 0)+2)
    end = root(lambda t:eval_series(t,b), peak, (lam or 0)+3)
    return peak,eval_series(peak,b),end,m.exp(-end)

def bessel(z,j):
    v = 1.0/m.factorial(j)
    terms = [v]
    for i in range(1,36):
        v *= z/i/(i+j)
        terms.append(v)
    return m.fsum(terms)

def aux(z):
    D = bessel(z,0)-1
    h = z*bessel(z,1)/(2*D)
    return m.fsum(h**j*bessel(z,j) for j in range(1,31))-D,h

def main():
    z = root(lambda z:aux(z)[0],0.1,2)
    t = aux(z)[1]
    lam = z/t
    peak, height, end, x = original(lam)
    assert abs(peak-t)<1e-12
    print(f'z={z:.14f}  lambda={lam:.14f}  peak_time={t:.14f}  M={height:.14f}')
    print('Poisson: parameter / peak time / height / final time / final ignorant / asymptotic ratio')
    for l in [0.1,1,lam,2,4,8,16,32,64,128]:
        r = original(l)
        ratio = r[1]*l**1.5*m.exp(l/4-0.25)*m.sqrt(2*m.pi)/8
        print('%10.6f  %12.9f  %.10g  %12.9f  %.10g  %.9f'%(l,*r,ratio))
    w = root(lambda t:m.exp(-t)-t,0,1)
    rho = root(lambda t:1-m.exp(-t)-t*t/2,1,2)
    print('Uniform: k / peak time / height / final time / final ignorant / scaled height')
    for k in [1,2,3,4,5,8,12,20,100]:
        r = original(k=k)
        print('%3d  %14.11f  %.11f  %14.11f  %.11f  %.11f'%(k,*r,(k+1)*r[1]))
    print(f'omega={w:.14f}  scaled_height={1-w-w*w/2:.14f}  rho={rho:.14f}  x={m.exp(-rho):.14f}')
    assert abs(original(2)[1]-0.093006)<1e-6
    # The lower bound in certify.py disagrees with the preprint's Table 1.
    assert 0.0007231 < original(16)[1] < 0.0007232
    print('Preprint Table 1 at lambda=16: 0.000716. See the fixed-time certificate.')
    ms=[original(l/10)[1] for l in range(1,401)]
    assert all(a<b for a,b in zip(ms[:16],ms[1:17]))
    assert all(a>b for a,b in zip(ms[16:],ms[17:]))
    print("Grid check on [0.1,40] in steps of 0.1 passed.")

if __name__ == "__main__":
    main()
