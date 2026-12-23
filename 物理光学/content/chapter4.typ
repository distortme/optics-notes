#import "/note-temp/note.typ": *
#show math.accent: set math.accent(size: 120%)
= 光的偏振
== 光传播的各向异性过程和各向异性介质
+ *偏振状态*描述一束光是属于完全偏振光、部分偏振光还是自然光。
+ *偏振光*的定义是，在空间任一点，其电场或磁场始终沿着一条确定的不随时间改变的直线方向振动。$vb(D)$与$vb(k)$所确定的平面称为*偏振面*。*线偏振光*的偏振面不随时间改变，是完全偏振光中唯一不要求电磁场简谐振动的光。唯有线偏振光可兼具多频率和确定偏振态。
+ *椭圆偏振光*在空间任一点$vb(D)$的矢端运动轨迹是一个在垂直于传播方向的平面内的椭圆。
+ 设光沿$z$轴传播，则$vb(D)$在$x O y$平面内的位置由相位$k z-omega t$决定。当$z$固定时，随$t$增大，若$vb(D)$沿顺时针方向旋转，则称为*右旋*的，$sin delta<0$；反之则是*左旋*的，$sin delta>0$。$
D_x&=D_(x 0)cos(k z-omega t+phi_(x 0))\
D_y&=D_(y 0)cos(k z-omega t+phi_(y 0)) $#v(-0.3em)$
delta=phi_(x 0)-phi_(y 0)&->
D_x^2/D_(x 0)^2+D_y^2/D_(y 0)^2-2(D_x D_y)/(D_(x 0) D_(y 0))cos delta=sin^2 delta
$
+ $delta=m pi+pi/2$为*正椭圆偏振光*，同时满足$D_(x 0)=D_(y 0)$为*圆偏振光*。$delta=m pi$为*线偏振光*。
+ 具有不同$delta$或$D_(y 0)/D_(x 0)$的部分偏振光被视为具有不同*偏振态*。如果$delta$和$D_(y 0)/D_(x 0)$相同，即使$D_(x 0),D_(y 0),phi_(x 0),phi_(y 0)$不同，也被视为具有相同偏振态。
+ *偏振问题三要素*：光源偏振态、介质各向异性、输出光的光学特性和参数。
+ 设部分偏振光的完全偏振成分和自然光成分的光强分别为$I_P,I_N$，总光强$I=I_P+I_N$。完全偏振光$P=1$，自然光$P$=0，部分偏振光$0<P<1$。任意偏振状态的光总可以分解为两个偏振方向正交的线偏振光，记为$I_x,I_y$。$I=I_x+I_y$。特别地，当部分偏振光的完全偏振成分是沿$y$方向的线偏振光时，有$I_y>I_x, space I_P=I_y-I_x,space I_N=2I_x$。此时$
P=(I_P)/(I_P+I_N)=(I_y-I_x)/(I_y+I_x)
$
+ *广义双折射*是指由于光的偏振态不同和介质的光学各向异性导致的传播特性差异。
+ *琼斯矢量*$vb(J)$用于表示完全偏振光的偏振态，其厄米共轭记为$vb(J)^+$，其归一化记为$vb(J)_0$。$
vb(D)=vb(J)exp[j(k z-omega t)]\
vb(J)=mat(D_(x 0)exp(j phi_(x 0));D_(y 0)exp(j phi_(y 0)))=exp(j phi_(x 0))mat(D_(x 0);D_(y 0)exp(j delta))\
vb(J)^+=mat(D_(x 0)exp(-j phi_(x 0)),D_(y 0)exp(-j phi_(y 0)))\
I=D_(x 0)^2+D_(y 0)^2=vb(J)^+ dprod vb(J) $#v(-0.9em)$ "     "
vb(J)_0=vb(J)/sqrt(I)=exp(j phi_(x 0))(D_(x 0)^2+D_(y 0)^2)^(-1"/"2)mat(D_(x 0);D_(y 0)exp(j delta))
$
+ 特殊偏振光的归一化琼斯矢量($exp(j phi_(x 0))$不影响偏振态和光强，常略去)$
"正椭圆偏振光"(delta=plus.minus pi/2)"   "&exp(j phi_(x 0))(D_(x 0)^2+D_(y 0)^2)^(-1"/"2)mat(D_(x 0);plus.minus j D_(y 0))\
"圆偏振光"(delta=plus.minus pi/2, D_(x 0)=D_(y 0))"   "&sqrt(2)/2 exp(j phi_(x 0))mat(1;plus.minus j)\
"线偏振光"(delta=0,pi)"   "&exp(j phi_(x 0))mat(cos theta; sin theta)
$
+ 对于两同向传播的同频偏振光$vb(D)_1,vb(D)_2$，定义$vb(J)_1$在$vb(J)_2$上的投影$
vb(J)_1(vb(J)_2)=vb(J)_1^TT dprod vb(J)_20^*
$
+ 若两束同向同频偏振光满足$vb(D)_1^TT dprod vb(D)_20^*=0<->vb(D)_2^TT dprod vb(D)_10^*=0$，则称这两束光的偏振态相互*正交*，简称这两束光正交。当两线偏振光正交时，其振动方向相互垂直；左旋和右旋圆偏振光相互正交。同向同频偏振光合成时，偏振态可直接叠加，$vb(J)=vb(J)_1+vb(J)_2$。一束偏振光可分解为两束相互正交的同向同频偏振光，$vb(J)=a vb(J)_10+b vb(J)_20$，称为*正交分解*。其中，$a=vb(J)^TT dprod vb(J)_10^*,space b=vb(J)^TT dprod vb(J)_20^*$。线偏振光可分解为左旋和右旋圆偏振光$
mat(cos theta;sin theta)=1/2 exp(-j theta)mat(1;j)+1/2 exp(j theta)mat(1;-j)
$
== 晶体光学基础
+ 晶体中的物质方程如下，$[chi],[epsilon]$为实对称矩阵。在适当坐标系下，实对称矩阵可化为对角矩阵，称为晶体的主轴坐标系，简称*主轴系*，所得$epsilon_x,epsilon_y,epsilon_z$称为晶体的三个*主介电常数*。#v(0.2em)$
vb(P)&=[chi]dprod vb(E)\
vb(D)&=epsilon_0 vb(E)+vb(P)=[epsilon] dprod vb(E)\
[epsilon]&=epsilon_0[I]+[chi]->mat(epsilon_x,0,0;0,epsilon_y,0;0,0,epsilon_z)=epsilon_0[epsilon_r]\
D_x&=epsilon_x E_x,space D_y=epsilon_y E_y,space D_z=epsilon_z E_z
$#v(0.1em)
+ 当三个主介电常数不等时，晶体对不同方向的$vb(E)$做出不同的反应，$vb(D)$与$vb(E)$不再同向。记波法线方向单位矢量$vb(s)$，对晶体解麦克斯韦方程组就得到晶体波动方程和菲涅尔方程#v(0.15em)$
vb(k)cprod vb(E)&=omega mu_0 vb(H),space &vb(k) dprod vb(H)&=0\
vb(k)cprod vb(H)&=-omega vb(D),space &vb(k)dprod vb(D)&=0\
k^2vb(E)-vb(k)(vb(k)dprod vb(E))&=omega^2 mu_0 vb(D),space&vb(k)&=omega/c n vb(s) $$
vb(D)&=epsilon_0[epsilon_r]vb(E)=&epsilon_0 n^2[vb(E)&-vb(s)(vb(s)dprod vb(E))] $$
sum_i s_i^2/(1"/"n_i^2+1"/"n^2)=0
$
+ 菲涅尔方程对给定$vb(s)$一般有两个正根$n',n''$，也即一个波法向对应两个折射率。构造满足$vb(r)=n hat(vb(D))$的空间，定义三个*主折射率*$n_x^2=epsilon_(r x),space n_y^2=epsilon_(r y),space n_z^2=epsilon_(r z)$。定义*折射率椭球*如下式，则平面$vb(s)dprod vb(r)=0$与折射率椭球相交所得的椭圆，其两个半轴长度恰为这两个折射率。$
x^2/n_x^2+y^2/n_y^2+z^2/n_z^2=1
$
+ #grid(
  columns: (8fr, 5fr),
  column-gutter: 0.5em,
  par(first-line-indent: 0em)[在折射率椭球中，给定$vb(k)$时所得的两个半轴，既确定了两个折射率，称为$k$光波的*本征折射率*，也确定了$vb(D)$的两个方向，称为*本征振动方向*，而$vb(E)$的方向则是椭球面在$vb(D)$方向的法线方向，$vb(E)$与$vb(D)$的夹角称为*离散角*。坡印亭矢量$vb(S)$在$vb(k),vb(E)$构成的平面内与$vb(E)$垂直的方向，则$vb(S)$与$vb(s)$的夹角同样为离散角。$vb(H),vb(B)$垂直于偏振面。],  place(align(top, figure(image("../img/方向.png"))), dy: -20pt, dx: 5pt
  ))
+ $n_x=n_y=n_z$的晶体称为称为*各向同性晶体*，否则为*各向异性晶体*。各向异性晶体中，三个主折射率都不等的称为*双轴晶体*，恰有两个相等的为*单轴晶体*。各向同性晶体的折射率椭球退化为球，单轴晶体的折射率椭球旋转对称。
+ *狭义双折射*是指在各向异性晶体内部对于给定波矢方向一般有两个折射率不同的本征偏振模。各向异性晶体的*光轴*是指光沿该方向传播时两个偏振分量折射率相同，不发生双折射的方向。光轴实际上就是折射率椭球中心圆截面的法向。单轴晶体有一个光轴，与折射率椭球的旋转对称轴重合；双轴晶体有两个光轴，与折射率椭球的中轴垂直。
+ 设单轴晶体的折射率椭球以$z$轴为旋转对称轴，$n_x,n_y$可写为$n_o$，称为*寻常折射率*，$n_z$写作$n_e$，称为*主异常折射率*。$n_o<n_e$的称为*正单轴晶体*，$n_o>n_e$的称为*负单轴晶体*。将$vb(k)$与光轴决定的平面称为*主平面*，则单轴晶体总有一个本征振动方向是垂直于主平面的方向，对应的本征折射率$n_1=n_o$，沿该方向偏振的光称为*寻常光*；另一个本征振动方向在主平面内与$vb(k)$垂直，对应的本征折射率$n_2$介于$n_o$和$n_e$之间，称为*异常折射率*，沿该方向偏振的光称为*异常光*。设$vb(k)$与$z$轴的夹角为$gamma$，由于$n_e$与$n_o$通常比较接近，有$
1/n_2^2=(cos^2 gamma)/n_o^2+(sin^2 gamma)/n_e^2 $#v(-0.1em)$
n_2 approx n_o+(n_e-n_o)sin^2 gamma
$
+ $n$不同的两个本征偏振分量在各向异性晶体中传播距离$d$后，引起光程差$(n_2-n_1)d$。
+ 从各向同性介质正入射进入单轴晶体时，由于波矢切向连续，晶体中只有一个波矢方向。
  + 光轴垂直于界面。此时不发生双折射。
  + 光轴平行于界面。此时$n_1=n_o,space n_2=n_e$，引入光程差$Delta=(n_o-n_e)d$。
  + 光轴倾斜。此时存在两个坡印亭矢量方向。
== 偏振光的产生、转换和检验
+ 只让具有一定振动方向的光波通过的光学元件称为*线偏器*，该方向称为线偏器的*主方向*或*透射方向*。用于将自然光变为振动方向平行于主方向的线偏振光的线偏器称为*起偏器*。自然光通过实际起偏器后仍含有少量垂直偏振成分，成为部分偏振光。记*光能利用率*也即主方向振动成分透过率$T_y$，垂直于主方向振动成分透过率$T_x$，*偏振度*$P_p$和*消光比*$rho$$
rho=T_x/T_y,space P_p=(T_y-T_x)/(T_y+T_x)=(1-rho)/(1+rho)
$
+ *反射式起偏器*是利用布儒斯特定律，将适当取向的反射镜用作线偏器，其主方向垂直于入射面。其$T_y=cos^2(2 theta_B)$，光能利用率低，使用光谱范围宽，存在一定的折射率色散。
+ *折射式起偏器*同样利用布儒斯特定律，但使用多块平行平板平行堆叠，称为*玻璃堆*。其原理是自然光以布儒斯特角入射时，$s$分量只有一部分透过而$p$分量全部透过，又因为平行平板以布儒斯特角入射时同样以布儒斯特角出射，多次透射后出射光将接近线偏振光。其光能利用率高，偏振度稍差，使用光谱范围受玻璃透射性能限制。
+ 将玻璃堆中的玻璃板和空气层换成高低折射率交替排列的多层介质膜，并把它夹在两块直角玻璃棱镜之间，就构成*干涉型偏振分束棱镜*。当自然光正入射时，即使它在介质膜上的入射角$45degree$不是布儒斯特角，仍可通过适当选择截止折射率和膜层厚度，利用多层膜的多光束干涉效果，得到两束高偏振度的出射光(反射和透射)。
+ *二向色性起偏器*用二向色性材料制成。二向色性是指材料对不同偏振态的光吸收不同。
+ *晶体起偏器*利用各向异性晶体中两束折射光都是线偏振光的特性，设法只让其中一束光出射或使两束光沿不同方向传播。
+ 线偏振光通过理想线偏器时遵循*马吕斯定律*$I_A=I_P cos^2 theta$，其中$I_A,I_P$分别是入射光和透射光的光强，$theta$是入射光振动方向与线偏器主方向的夹角。利用这一性质可以检验被检光是否是线偏振光，并测定线偏振光的振动方向。用于这种目的的线偏器称为*检偏器*。
+ *线偏振光的检验*：旋转检偏器，如果被检光是线偏振光，则可以观察到透射光光强随主方向旋转而变化的现象，且当主方向位于某个方位时，透射光强度为零，则线偏振光的振动方向与此时的主方向垂直；如果被检光不是线偏振光，即使有可能观察到透射光光强随主方向旋转而变化，但不论主方向如何，都无法获得零光强输出。
+ *将自然光转化为椭圆偏振光的方法*：首先使自然光通过线偏器，从而保证振幅比和相位差为定值($D_(y 0)/D_(x 0)=tan theta, delta=0,pi$)，随后通过波片调整相位差。
+ *波片*的作用是在已知的两个正交偏振方向上，为入射的偏振光引入特定附加相位差。实际的波片大多是一块光轴平行于表面的单轴晶体薄板。#v(-0.2em)$
Delta phi=(2pi)/lambda_0 d(n_e-n_o)
$#v(-0.2em)
+ *四分之一波片*、*半波片*、*全波片*的光程差依次为$(lambda_0/4,lambda_0/2,lambda_0)plus.minus N lambda_0$，引起的相位差依次为$(pi/2,pi,2pi)plus.minus 2N pi$。在波片上标注*快轴*($u$)或*慢轴*($v$)方向。以迎光方向观察$x O y$平面，设$u-v$轴由$x-y$轴逆时针旋转$alpha$得到，则根据通过波片前后琼斯矢量的变化可求出波片的*琼斯矩阵*$vb(M)$。该公式略去了波片引起的整体相位延迟。$
vb(J)'_(u v)&=mat(1,0;0,exp(j Delta phi))vb(J)_(u v),&space 
vb(J)'_(u v)&=vb(M)vb(J)_(u v)->vb(M)_(u v)=mat(1,0;0,exp(j Delta phi))\
vb(J)_(u v)&=mat(cos alpha, sin alpha; -sin alpha, cos alpha)vb(J)_(x y),&space
vb(J)'_(x y)&=mat(cos alpha, -sin alpha; sin alpha, cos alpha)vb(J)'_(u v)\
vb(J)'_(x y)&=vb(M)vb(J)_(x y)"     "->&vb(M)&=mat(
  cos^2 alpha+sin^2 alpha exp(j Delta phi),
  sin alpha cos alpha [1-exp(j Delta phi)];
  sin alpha cos alpha [1-exp(j Delta phi)],
  sin^2 alpha+cos^2 alpha exp(j Delta phi)
)\
$
+ 线偏器、四分之一波片和半波片的琼斯矩阵及其应用(线偏器的主方向设为$u$)$
vb(M)_(1"/"4)&=mat(
  cos^2 alpha+j sin^2 alpha,
  sin alpha cos alpha (1-j);
  sin alpha cos alpha(1-j),
  sin^2 alpha+j cos^2 alpha
)\
vb(M)_(1"/"2)&=mat(
  cos 2alpha, sin 2alpha;
  sin 2alpha, cos 2alpha
)\
vb(M)_P&=mat(
  cos^2 alpha,sin alpha cos alpha;
  sin alpha cos alpha,sin^2 alpha
)\
vb(M)_(1"/"4)mat(cos theta;sin theta)&=mat(cos alpha, -sin alpha; sin alpha, cos alpha)mat(cos(theta-alpha);j sin(theta-alpha))\
vb(M)_(1"/"2)mat(cos theta;sin theta)&=mat(cos(2alpha-theta);sin(2alpha-theta))\
vb(M)_(1"/"4u v)mat(a;b)&=mat(a;j b),space vb(M)_(1"/"2u v)mat(a;b)=mat(a;-b),space vb(M)_(P u v)mat(a;b)=mat(a;0)
$
+ 四分之一波片的典型应用是使线偏振光和椭圆偏振光互相转变，波片的$u-v$轴与椭圆长短轴重合，对应线偏振光为椭圆正外接矩形的对角线，其中从慢轴逆时针转向快轴的为右旋。半波片的典型应用是使线偏振光或椭圆偏振光关于$u-v$轴镜像，旋向相反。
+ *椭圆偏振光的检验*：首先用线偏器测定椭圆长短轴方向，之后在线偏器前加一个快轴与长轴重合的四分之一波片，则椭圆偏振光变成线偏振光，可测得其偏振方向，从而$abs(tan theta)=b/a$，并确定旋向。设椭圆长轴与线偏器主方向夹角$beta$，则$I=(a^2-b^2)cos^2 beta+b^2$，最大值主方向对应长轴，最小值主方向对应短轴。如果(A)光强不发生变化，为圆偏振光或自然光或部分圆偏振光；如果(B)能消光，为线偏振光；否则(C)为椭圆偏振光或部分椭圆偏振光或部分线偏振光。(AA)为自然光，(AB)为圆偏振光，(AC)为部分圆偏振光，(CB)为椭圆偏振光，(CC)为部分椭圆偏振光($theta!=0$)或部分线偏振光($theta=0$)。
