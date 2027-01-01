import random, math, sys
from PIL import Image
OUT=__import__('os').path.dirname(__import__('os').path.abspath(__file__))+'/'
H=lambda s:tuple(int(s[i:i+2],16) for i in(0,2,4))
SKY=[H(c) for c in('0e1028','151838','1f214a','2c2b5e','3f3872','5b4a86')]
ST=[H(c) for c in('23253f','343856','4a5070','666d8c','878fa9','adb5c6')]
MOSS=[H(c) for c in('1f4a45','2f6b55','4d9468','86c07a')]
GL=[H(c) for c in('12606e','1fa0a0','4fe0c8','b8fff0','ffffff')]
GR=[H(c) for c in('101a2c','16283a','1d3a47','2a5352')]
BAY=[[0,8,2,10],[12,4,14,6],[3,11,1,9],[15,7,13,5]]
def dth(x,y):return (BAY[y%4][x%4]+.5)/16
def sky(im,hor):
    for y in range(im.height):
        for x in range(im.width):
            v=min(y/hor,1)*(len(SKY)-1); i=int(v)
            if v-i>dth(x,y):i+=1
            im.putpixel((x,y),SKY[min(i,len(SKY)-1)])
def stars(im,n,hor,rnd,avoid=lambda x,y:False):
    for _ in range(n):
        x,y=rnd.randrange(im.width),rnd.randrange(int(hor*.75))
        if avoid(x,y):continue
        im.putpixel((x,y),rnd.choice([H('6c6fa8'),H('a9b0dc'),H('f2f4ff')]))
def glow(im,cx,cy,r,lv=3,keep=None):
    for y in range(max(0,int(cy-r)),min(im.height,int(cy+r)+1)):
        for x in range(max(0,int(cx-r)),min(im.width,int(cx+r)+1)):
            d=math.hypot(x-cx,y-cy)/r
            if d>=1 or (keep and keep(x,y)):continue
            v=(1-d)**1.3*lv; i=int(v)+(1 if v-int(v)>dth(x,y) else 0)
            if i:
                a=.15*i; p=im.getpixel((x,y)); im.putpixel((x,y),tuple(int(p[k]*(1-a)+GL[1][k]*a) for k in range(3)))
RUNE=["....#....","...#.#...","..#...#..",".#..#..#.","..#...#..","...#.#...","....#....",".........",".#.....#.","..#...#..","...#.#...","....#....",".........","....#...."]
# linhas do monolito, do topo à base: (esquerda, fim da frente, fim da lateral)
def rows(h):
    out=[];g=1+(h-36)/60
    top=[(-5,-3,-3),(-6,-1,0),(-6,1,2),(-7,2,5),(-7,4,7),(-7,5,9)]
    for i in range(h):
        t=i/(h-1)
        L=-7-round(3.4*t*g); F=5+round(3.2*t*g); S=F+4
        if i<6:L,F,S=top[i]
        if i in(15,16):L+=1
        if i in(23,24,25):S-=1
        if i==h-9:L+=1
        out.append((L,F,S))
    return out
def stone(im,cx,base,h,seed=4):
    r=random.Random(seed);R=rows(h);top=base-h+1;px=set()
    for i,(L,F,S) in enumerate(R):
        y=top+i
        for x in range(L,S+1):
            px.add((cx+x,y))
            if x>F: c=1 if x<S else 0
            else:
                c=3
                if x<=L+1:c=5 if i<h*.5 else 4
                elif x==F:c=2
                elif r.random()<.13:c=r.choice([2,4])
            if x<=F and (i==0 or x>R[i-1][1]):c=5
            if i>h-5 and x<=F:c=max(1,c-1)
            if i and x<=F and x==R[i-1][1]:c=4
            im.putpixel((cx+x,y),ST[c])
    # rachaduras
    for pts in([(-6,8),(-5,9),(-5,10),(-4,11)],[(5,h-12),(4,h-11),(4,h-10),(3,h-9),(3,h-8)],[(8,12),(9,13),(8,14)]):
        for x,i in pts: im.putpixel((cx+x,top+i),ST[0 if x>6 else 1])
    # runa: entalhe escuro e luz
    ox,oy=cx-5,top+8
    for j,l in enumerate(RUNE):
        for k,c in enumerate(l):
            if c=='#':
                for dx,dy in((1,0),(-1,0),(0,1),(0,-1)):
                    q=(ox+k+dx,oy+j+dy); jj,kk=j+dy,k+dx
                    if not(0<=jj<len(RUNE) and 0<=kk<9 and RUNE[jj][kk]=='#'): im.putpixel(q,GL[0])
    for j,l in enumerate(RUNE):
        for k,c in enumerate(l):
            if c=='#': im.putpixel((ox+k,oy+j),GL[2] if j not in(3,11,13) else GL[3])
    im.putpixel((ox+4,oy+3),GL[4])
    # musgo na base e no ombro
    for x in range(-11,15):
        n=r.choice([1,2,2,3,4]) if x<9 else 1
        for k in range(n):
            q=(cx+x,base-k)
            if q in px: im.putpixel(q,MOSS[min(3,(1 if x<8 else 0)+(k==n-1)+(x<-4))])
    for x,i,c in((3,4,2),(4,4,2),(5,5,2),(4,5,1),(6,5,1),(5,6,1),(7,5,0),(5,7,1)):
        im.putpixel((cx+x,top+i),MOSS[c])
    return px,(cx-1,oy+5)
def rock(im,x,y,w,h):
    for j in range(h):
        ins=(1 if j==0 else 0)
        for k in range(ins,w-ins):
            c=4 if j==0 else 3 if k<w*.45 else 2
            if j==h-1:c=1
            im.putpixel((x+k,y-h+1+j),ST[c])
def grass(im,y0,rnd,f=lambda x:0):
    for x in range(im.width):
        g=y0+f(x)
        for y in range(g,im.height):
            d=(y-g)/max(1,im.height-g)
            i=3 if y==g else 2 if d<.3 else 1 if d<.7 else 0
            if y>g and rnd.random()<.06:i=min(3,i+1)
            im.putpixel((x,y),GR[i])
        if rnd.random()<.3: im.putpixel((x,g-1),GR[3])
def motes(im,pts):
    for x,y,c in pts: im.putpixel((x,y),GL[c])
def icon():
    rnd=random.Random(7);N=48;im=Image.new('RGB',(N,N))
    sky(im,38);stars(im,26,40,rnd)
    grass(im,40,rnd,lambda x:round(1.5*abs(x-24)/24))
    glow(im,23,19,23,3)
    stone(im,23,42,36)
    rock(im,6,44,6,3);rock(im,37,45,7,4);rock(im,31,46,4,2)
    motes(im,[(8,22,2),(39,15,2),(11,12,1),(36,28,1),(41,24,1),(7,31,1),(35,6,1)])
    return im
F={'W':["##.....##"]*4+["##..#..##"]*2+["##.###.##"]*2+["####.####","###...###","##.....##"],
'A':["...###...","..#####..","..##.##..",".##...##.",".##...##.","##.....##","#########","#########"]+["##.....##"]*3,
'Y':["##.....##","##.....##",".##...##.",".##...##.","..##.##..","..#####.."]+["...###..."]*5,
'S':[".#######.","#########","##.....##","##.......","########.",".########",".......##",".......##","##.....##","#########",".#######."],
'T':["#########","#########"]+["...###..."]*9,
'O':[".#######.","#########"]+["##.....##"]*7+["#########",".#######."],
'N':["##.....##","###....##","####...##","##.##..##","##.##..##","##..##.##","##..##.##","##...####","##....###","##.....##","##.....##"],
'E':["#########","#########","##.......","##.......","#######..","#######..","##.......","##.......","##.......","#########","#########"]}
S3={'A':'010101111101101','B':'110101110101110','C':'011100100100011','D':'110101101101110','E':'111100110100111','F':'111100110100100','G':'011100101101011','I':'111010010010111','K':'101101110101101','L':'100100100100111','M':'101111111101101','N':'110101101101101','O':'010101101101010','P':'110101110100100','R':'110101110101101','S':'011100010001110','T':'111010010010010','U':'101101101101111','V':'101101101101010','W':'101101111111101','Y':'101101010010010','H':'101101111101101','-':'000000111000000','.':'000000000000010',' ':'0'*15}
def small(im,t,x,y,c):
    for ch in t:
        for i,b in enumerate(S3[ch]):
            if b=='1':
                im.putpixel((x+i%3,y+i//3+1),SKY[0]);
        for i,b in enumerate(S3[ch]):
            if b=='1': im.putpixel((x+i%3,y+i//3),c)
        x+=4
def title(im,t,x,y,s=2):
    for off,pas in((2,0),(0,1)):
        cx=x
        for ch in t:
            for j,l in enumerate(F[ch]):
                for k,c in enumerate(l):
                    if c!='#':continue
                    for a in range(s):
                        for b in range(s):
                            X,Y=cx+k*s+b,y+j*s+a
                            if not pas:
                                for o in(1,2): im.putpixel((X+o-1,Y+o),SKY[0])
                            else:
                                up=j==0 or F[ch][j-1][k]!='#'
                                v=j/10*3; i=5-int(v)-(1 if v-int(v)>dth(X,Y) else 0)
                                col=ST[max(3,i)]
                                if up and a==0: col=H('eef3fa')
                                im.putpixel((X,Y),col)
            cx+=11*s
def ridge(im,base,amp,col,seed,hi=None):
    r=random.Random(seed);ph=[r.random()*6.3 for _ in range(4)]
    for x in range(im.width):
        v=sum(math.sin(x/w+ph[i])*a for i,(w,a) in enumerate(((31,.5),(13,.28),(7,.14),(3.1,.08))))
        t=int(base-amp*(.5+v*.5))
        for y in range(t,im.height): im.putpixel((x,y),col)
        if hi: im.putpixel((x,t),hi)
def banner():
    rnd=random.Random(21);W,Hh=320,92;im=Image.new('RGB',(W,Hh))
    sky(im,70);stars(im,120,70,rnd,lambda x,y:14<x<196 and 16<y<60)
    for y in range(-6,7):
        for x in range(-6,7):
            if x*x+y*y<=38 and (x-3)**2+(y+2)**2>27: im.putpixel((212+x,15+y),H('f1edd6'))
    ridge(im,66,26,H('2a2a58'),3,H('3b3a70'));ridge(im,74,18,H('1c2147'),9,H('272d5a'))
    grass(im,76,rnd,lambda x:round(2*math.sin(x/38)))
    glow(im,268,52,44,3)
    # caminho de pedras até o monolito
    for x,y,w,h in((18,87,9,3),(44,84,8,3),(70,88,9,3),(97,85,8,3),(124,88,8,3),(150,84,7,3),(175,87,7,3),(198,84,6,3),(219,86,6,2),(238,84,5,2)): rock(im,x,y,w,h)
    stone(im,269,82,46,seed=11)
    rock(im,251,84,7,4);rock(im,285,85,8,5);rock(im,294,86,5,3)
    motes(im,[(246,40,2),(295,30,2),(252,22,1),(291,52,1),(300,44,1),(240,56,1),(286,18,1),(258,12,1),(232,36,1)])
    title(im,'WAYSTONE',18,20)
    small(im,'SPEC-DRIVEN DEVELOPMENT THAT TRAVELS LIGHT',19,50,H('7fe9d6'))
    return im
i=icon();i.save(OUT+'icon-48.png');i.resize((960,960),0).save(OUT+'icon.png')
b=banner();b.resize((1280,368),0).save(OUT+'banner.png')
