"""Build the two-panel vector figure in the paper from independent drift evaluations."""
from pathlib import Path
from diagnostics import original

out = Path(__file__).resolve().parents[1] / 'research' / 'peaks.svg'
teal, ink, bronze, grid = '#006562', '#172735', '#ac5924', '#ccd7dc'
s = ['<svg xmlns="http://www.w3.org/2000/svg" width="800" height="189" viewBox="0 0 800 189">']
def line(x,y,a,b,color=grid,extra=''):
    s.append(f'<path d="M{x},{y} L{a},{b}" stroke="{color}" stroke-width="1.2" {extra}/>')
def dot(x,y,r,color):
    s.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{color}"/>')
def label(x,y,content,anchor='middle',color=ink,size=14,weight=400):
    s.append(f'<text x="{x}" y="{y}" text-anchor="{anchor}" fill="{color}" font-family="Libertinus Serif" font-size="{size}" font-weight="{weight}">{content}</text>')

label(4,16,'A    Poisson peak fraction', 'start',teal,17,700)
label(419,16,'B    Uniform peak scaled by k + 1', 'start',teal,17,700)
for y, la, lb in [(38,'10%','0.28'), (89,'5%','0.23'),(140,'0','0.18')]:
    for x,l in [(45,la),(464,lb)]:
        label(x-8,y+5,l,'end')
        line(x,y,x+315,y)
for i in range(5):
    label(45+315*i/4,158,str(i*2))
for k in range(1,9):
    label(464+(k-1)*45,158,str(k))
label(202,182,'Mean threshold λ')
label(622,182,'Upper threshold k')
pts=[(45,140)]
for j in range(1,161):
    lam = j/20
    pts.append((45+315*lam/8,140-1020*original(lam)[1]))
coords=' '.join(f'{x:.3f},{y:.3f}' for x,y in pts)
s.append(f'<polyline points="{coords}" stroke="{teal}" fill="none" stroke-width="2.6"/>')
x=45+315*1.66915252/8
y=140-1020*0.095156993
line(x,y,x,140,bronze,'stroke-dasharray="4 4"')
dot(x,y,4.1,bronze)
label(157,57,'9.516%', 'start',bronze,15,700)
yl=140-1020*(0.27203095366-.18)
line(464,yl,779,yl,bronze,'stroke-dasharray="5 4"')
for k in range(1,9):
    x=464+(k-1)*45
    y=140-1020*((k+1)*original(k=k)[1]-.18)
    line(x,y,x,140,teal)
    dot(x,y,4,teal)
s.append('<rect x="674" y="58" width="110" height="21" fill="white"/>')
label(775,73,'Limit 0.27203', 'end',bronze,15,700)
s.append('</svg>')
out.write_text('\n'.join(s)+'\n',encoding='utf8')
