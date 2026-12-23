#import "/note-temp/note.typ": *
#show math.accent: set math.accent(size: 120%)
= 光波的基本性质
#v(-0.2em)
== 麦克斯韦方程组的建立
+ *库仑定律*即两静止带电小球间的力$F prop Q_1Q_2/r^2$。库仑定律是静电场的实验定律。
+ *电场强度*$vb(E)$定义为$dif vb(F)=dif q vb(E)$，或写作$vb(f)_e=rho vb(E)$，其中$rho=dv(q,V)$。
+ *静电场的叠加原理*是一条实验定律，只在线性介质中成立。
+ *高斯电定律*$integral.surf_(partial V) vb(E) dprod dif vb(S)=Q/epsilon_0$，或写作$div vb(E)=rho/epsilon_0$，可由库仑定律和静电场的叠加原理，以及电场强度的定义式得到。该定律同样适用于运动电荷。
+ *毕奥萨伐尔定律*即无限长直导线对磁极的力$F prop I/r$。毕奥萨伐尔定律是一条实验定律。
+ *磁感应强度*$vb(B)$定义为$dif vb(F)=I dif vb(l) cprod vb(B)$，或写作$vb(f)_m=vb(J) cprod vb(B)$，其中$vb(J) dif V=I dif vb(l)$。
+ *静磁场的叠加原理*是一条实验定律，只在线性介质中成立。
+ *安培环路定理*$integral.cont_(partial S) vb(B) dprod dif vb(l)=mu_0 I$，或写作$curl vb(B)=mu_0 vb(J)$，可由毕奥萨伐尔定律和静磁场的叠加原理，以及磁感应强度的定义式得到。
+ *磁单极子不存在*是一条实验定律，由此可直接得到*高斯磁定律*$integral.surf_(partial V) vb(B) dprod dif vb(S)=0$，或写作$div vb(B)=0$。从毕奥萨伐尔定律可直接得到静磁场的无源性，但只适用于静磁场；正如从库仑定律可以直接得到静电场的无旋性，但只适用于静电场。高斯磁定律则普遍适用。
+ *法拉第电磁感应定律*$cal(E)=integral.cont_(partial S)vb(E)dprod dif vb(l)=-dv(integral.double_S vb(B) dprod dif vb(S),t)$，或对不随时间变化的曲面写作$curl vb(E)=-pdv(vb(B),t)$，是一条实验定律。它说明静电场的无旋性并非普遍结论。
+ *电荷守恒定律*$integral.surf_(partial V) vb(J) dprod dif vb(S)=-integral.triple_V pdv(rho, t) dif V$，或写作$div J + pdv(rho, t)=0$，是一条实验定律。注意根据定义有$vb(J)=rho vb(v)$。对于恒定电流显然有$div vb(J)=0$。
+ *麦克斯韦位移电流假设*是为将安培环路定理推广到非恒稳情形引入的假设。安培环路定理蕴含了$div vb(J)=0$，当$pdv(rho,t)!=0$时，这与电荷守恒定律冲突。为此引入*位移电流*$I_D$和*位移电流密度*$vb(J)_D$，将安培环路定理修正为*安培麦克斯韦定律*$integral.cont_(partial S)vb(B)dprod dif vb(l)=&mu_0 (I+I_D)$，或写作$curl vb(B)=mu_0(vb(J)+vb(J)_D)$，则只需$div (vb(J)+vb(J)_D)=0$。由电荷守恒定律和高斯电定律得$vb(J)_D=epsilon_0 pdv(vb(E),t)$，则$I_D=integral.double vb(J)_D dprod dif vb(S)$。
+ *麦克斯韦方程组的微观形式或真空形式*并非只适用于真空，而是区别于介质形式$
"高斯电定律"quad&&integral.surf_(partial V) vb(E) dprod dif vb(S)=&1/epsilon_0 integral.triple_V rho dif V\
"高斯磁定律"quad&&integral.surf_(partial V) vb(B) dprod dif vb(S)=&0\
"法拉第电磁感应定律"quad&&integral.cont_(partial S)vb(E)dprod dif vb(l)=&-integral.double_S pdv(vb(B),t) dprod dif vb(S)\
"安培麦克斯韦定律"quad&&integral.cont_(partial S)vb(B)dprod dif vb(l)=&mu_0 integral.double_S (vb(J)+epsilon_0 pdv(vb(E),t))dprod dif vb(S)
$
+ *麦克斯韦方程组的真空形式的微分形式*只适用于电荷电流连续分布的区域$
"高斯电定律"quad&&div vb(E)=&rho/epsilon_0\
"高斯磁定律"quad&&div vb(B)=&0\
"法拉第电磁感应定律"quad&&curl vb(E)=&-pdv(vb(B),t)\
"安培麦克斯韦定律"quad&&curl vb(B)=&mu_0vb(J)+epsilon_0mu_0 pdv(vb(E),t)
$
== 介质中的麦克斯韦方程组
+ *介质*是大量带电粒子组成的宏观连续系统，其内部存在不规则而迅速变化的微观电磁场。*电磁宏观量*是相应微观量在包含大量粒子的物理小体积和适当时间尺度上的统计平均。
+ 介质中被束缚的带电粒子，由于内部相互作用或外加电磁场作用，其排列呈现一定规律性，从而存在宏观等效电荷和宏观等效电流，称为*介质的极化和磁化*。
+ 当介质具有*空间局域性*，即没有*空间色散*时，其*极化强度*$vb(P)$和*磁化强度*$vb(M)$可用单位体积内的电偶极矩和磁偶极矩表示，即$vb(P)=dv(vb(p),V)$和$vb(M)=dv(vb(m),V)$，称为*偶极近似*。
+ *束缚电荷*$rho_b=-div vb(P)$是介质极化产生的宏观等效电荷，也称*极化电荷*$rho_p$。*束缚电流*$vb(J)_b=curl vb(M)+pdv(vb(P),t)$是介质磁化及时变极化产生的宏观等效电流，其中前者称为*磁化电流*$vb(J)_m=curl vb(M)$，后者称为*极化电流*$vb(J)_p=pdv(vb(P),t)$。相应地，束缚电荷和束缚电流之外的宏观电荷电流分布，称为*自由电荷*$rho_f$和*自由电流*$vb(J)_f$。则$rho=rho_f+rho_b$，$vb(J)=vb(J)_f+vb(J)_b$。
+ 麦克斯韦方程组可用$rho_f,vb(J)_f,vb(P),vb(M)$重写为#v(0.4em)$
"高斯电定律"quad&&div (epsilon_0 vb(E) + vb(P))=&rho_f\
"高斯磁定律"quad&&div vb(B)=&0\
"法拉第电磁感应定律"quad&&curl vb(E)=&-pdv(vb(B),t)\
"安培麦克斯韦定律"quad&&curl (vb(B)/mu_0-vb(M))=&vb(J)_f+pdv((epsilon_0 vb(E)+vb(P)),t)
$#v(0.1em)
+ 定义*电位移*$vb(D)=epsilon_0 vb(E)+vb(P)$，*磁场强度*$vb(H)=vb(B)/mu_0-vb(M)$，就得到*麦克斯韦方程组的介质形式或宏观形式的微分形式*$
"高斯电定律"quad&&div vb(D)=&rho_f\
"高斯磁定律"quad&&div vb(B)=&0\
"法拉第电磁感应定律"quad&&curl vb(E)=&-pdv(vb(B),t)\
"安培麦克斯韦定律"quad&&curl vb(H)=&vb(J)_f+pdv(vb(D),t)
$
+ *麦克斯韦方程组的介质形式或宏观形式*$
"高斯电定律"quad&&integral.surf_(partial V) vb(D) dprod dif vb(S)=&integral.triple_V rho_f dif V\
"高斯磁定律"quad&&integral.surf_(partial V) vb(B) dprod dif vb(S)=&0\
"法拉第电磁感应定律"quad&&integral.cont_(partial S)vb(E)dprod dif vb(l)=&-integral.double_S pdv(vb(B),t) dprod dif vb(S)\
"安培麦克斯韦定律"quad&&integral.cont_(partial S)vb(H)dprod dif vb(l)=&integral.double_S (vb(J)_f+pdv(vb(D),t))dprod dif vb(S)
$#v(0.15em)
+ 为了弥补微分形式只适用于电荷电流连续分布的区域的缺陷，引入*边值关系*，其中$sigma_f$是自由电荷面密度，$vb(alpha)_f$是自由电流面密度，$hat(vb(n))$是从介质1指向介质2的界面法向量#v(0.2em)$
hat(vb(n))dprod(D_2-&D_1)&=&sigma_f\
hat(vb(n))dprod(B_2-&B_1)&=&0\
hat(vb(n))cprod(E_2-&E_1)&=&vb(0)\
hat(vb(n))cprod(H_2-&H_1)&=&vb(alpha)_f
$
+ *传导电流*$vb(J)_c$是介质中自由电荷在电场作用下定向移动形成的电流，是自由电流的一种。
+ 电磁场与物质间宏观唯象的相互作用关系称为*本构关系*，即介质响应$vb(D),vb(H),vb(J)_c$与电磁场$vb(E),vb(B)$之间的关系。描述本构关系的方程称为*物质方程*。满足以下三个物质方程的介质称为*简单介质*，标量常数$epsilon,mu,sigma$分别称为*介电常数*、*磁导率*、*电导率*，统称*本构参数*$
vb(D)=epsilon vb(E)\
vb(B)=mu vb(H)\
vb(J)_c=sigma vb(E)
$
+ 简单介质的定义实际上包含了对介质的多个假设：*无电磁交叉响应*(即$vb(D),vb(H),vb(J)_c$分别只依赖电磁场的一个场量$vb(E),vb(B),vb(E)$，排除了磁电耦合、霍尔效应等电磁交叉响应)、*线性*(即介质对场的响应满足叠加原理，排除了饱和效应等非线性效应)、*空间局域性*(某一位置的响应不依赖于其他位置的场量，也即与空间频率无关，也称为*无空间色散*，排除了空间色散等非局域效应)、*瞬时性*(某一时刻的响应不依赖于其他时刻的场量，也即与时间频率无关，也称为*无色散*，排除了色散等非瞬时效应)、*均匀性*(关系不随位置变化，排除了非均匀介质)、*时不变性*(关系不随时间变化，排除了时变介质)、*各向同性*(关系在各个空间方向相同，排除了各向异性介质)。
+ $sigma=0$的简单介质称为*理想介质*，$vb(J)_f=vb(0)$且$rho=0$的理想介质称为*无源理想介质*。
#v(-0.2em)
== 电磁场的能量与能流
#v(-0.2em)
+ 自由电荷受到的*洛伦兹力密度*$vb(f)_f=rho_f vb(E)+vb(J)_f cprod vb(B)$。电磁场的*能流密度*即单位时间通过单位面积的电磁能量，方向为能量传播方向，用*坡印亭矢量*$vb(S)$表示。设电磁场的*能量密度*$w$，则某点电磁场能量密度的总减少速率$-pdv(w,t)$应该为该点电磁能量的净流出速率$div vb(S)$与该点电磁场对自由电荷做功消耗的功率密度$vb(f)_f dprod vb(v)$之和，即$
vb(f)_f dprod vb(v)&=(rho_f vb(E)+vb(J)_f cprod vb(B))dprod vb(v)\
&=vb(J)_f dprod vb(E)\
&=(curl vb(H)-pdv(vb(D),t))dprod vb(E)\
&=-div (vb(E) cprod vb(H))+vb(H) dprod (curl vb(E))-vb(E) dprod pdv(vb(D),t)\
&=-div (vb(E) cprod vb(H))-vb(E) dprod pdv(vb(D),t)-vb(H) dprod pdv(vb(B),t)\
&=-div vb(S)-pdv(w,t)
$
+ *电磁场的能量与能流*$
vb(S)=vb(E)cprod vb(H)\
pdv(w,t)=vb(E)dprod pdv(vb(D),t)+vb(H)dprod pdv(vb(B),t)
$
+ *简单介质中电磁场的能量与能流*$
vb(S)=1/mu vb(E)cprod vb(B)\
w=epsilon/2 E^2+1/(2 mu) vb(B)^2
$
+ *电磁波强度*$I$指能流密度$vb(S)$在接收器可分辨的时间间隔即响应时间$tau$内的时间平均值，即$I=abs(expval(vb(S)))$。对于均匀平面波，$I prop abs(vb(E))^2$，即*相对光强*$I=vb(E)dprod vb(E)^*$。*辐照度*$L=I cos alpha$是接收器上单位面积在单位时间内接收到的电磁波平均辐射能。
== 麦克斯韦方程组的电磁波解
+ 对于无源理想介质，麦克斯韦方程组可简化为*波动方程*和散度方程$
nabla^2 vb(E)=mu epsilon pdv(vb(E), t,2) quad and quad div vb(E)=0
$
+ 从波动方程得到光的*相速度*，由光在不同介质中的相速度差异可定义*折射率*$
v=1/sqrt(mu epsilon), c=1/sqrt(mu_0epsilon_0)\
n=c/v=sqrt(mu_r epsilon_r)
$
+ 对波动方程做*频谱分解*，得到*亥姆霍兹方程*，电磁波被分解为*时谐波*也即*单色波*的叠加$
dot(tilde(vb(E)))(vb(r),omega)=integral dif t dot(vb(E))(vb(r),t)e^(i omega t)\
nabla^2 dot(tilde(vb(E)))+omega^2 mu epsilon dot(tilde(vb(E)))=0
$
+ 对亥姆霍兹方程做*角谱展开*，得到*色散关系*，时谐波被分解为*简谐均匀平面波*的叠加$
dot(hat(vb(E)))(vb(k),omega)=integral.triple dif^3 vb(r) integral dif t dot(vb(E))(vb(r),t)e^(i(omega t - vb(k) dprod vb(r)))\
k=omega sqrt(mu epsilon)=omega/v=n k_0,space k_0=omega/c
$
+ *简谐均匀平面波*可定义为时空角频率唯一固定，且满足色散关系和散度方程的电磁场。称时间角频率$omega$为*角频率*，空间角频率$vb(k)$为*波矢*，其对应的时空频率称为*频率*$nu$和*波数*$n$，其时空周期为*周期*$T$和*波长*$lambda$#v(-0.1em)$
T=(2pi)/omega=1/nu,space lambda=(2pi)/k=1/n
$
+ *简谐均匀平面波的电场表达式*为#v(-0.1em)$
dot(vb(E))(vb(r),t)=dot(vb(E))_0 e^(i (vb(k) dprod vb(r) - omega t+phi_0))=mat(
    E_(x 0)e^(i phi_(x 0));
    E_(y 0)e^(i phi_(y 0));
    E_(z 0)e^(i phi_(z 0))
)e^(i(vb(k)dprod vb(r)-omega t))
$
+ $dot(vb(E))_0$称为简谐均匀平面波的*常复振幅矢量*。简谐均匀平面波在某一点的*复振幅*为$dot(vb(E))(vb(r))=dot(vb(E))_0 e^(i(vb(k) dprod vb(r)+phi_0))$，在某个时刻某个位置的*相位*$phi=vb(k)dprod vb(r)-omega t+phi_0$，其中的$phi_0$称为*初相位*。
+ 平面波的传播方向记为$vb(e)_vb(k)$，若以$z$轴为相位传播方向，各类平面波的电场表达式如下$
"平面波"quad&vb(E)(vb(r),t)=vb(E)_1 (x,y,z) vb(f)_1 (vb(e)_vb(k) dprod vb(r)-v t)+vb(E)_2 (x,y,z) vb(f)_2 (vb(e)_vb(k) dprod vb(r)-v t)+dots.c\
"均匀平面波"quad&vb(E)(vb(r),t)=vb(E)_1 (z) vb(f)_1 (vb(e)_vb(k) dprod vb(r)-v t)+vb(E)_2 (z) vb(f)_2 (vb(e)_vb(k) dprod vb(r)-v t)+dots.c\
"简谐平面波"quad&dot(vb(E))(vb(r),t)=vb(E)_0 (x,y) exp[j(vb(k) dprod vb(r)-omega t)]\
"简谐均匀平面波"quad&dot(vb(E))(vb(r),t)=vb(E)_0 exp[j(vb(k) dprod vb(r)-omega t)]
$
+ 简单介质中，$vb(e)_vb(k),vb(E),vb(B),v$的关系如下，这说明*均匀平面电磁波是横波*$
vb(e)_vb(k)dprod vb(E)=0\
vb(e)_(vb(k)) cprod vb(E)=v vb(B)
$
+ 相位差$2pi$的相邻等相面在指定方向的距离称为平面简谐波在该方向的*空间周期*，其倒数称为*空间频率*，则$vb(k)$方向的空间周期是$lambda$，称为*固有空间周期*。$
f_x=(cos alpha)/lambda, f_y=(cos beta)/lambda, f_z=(cos gamma)/lambda\
f_x^2+f_y^2+f_z^2=1/lambda^2=f^2
$
+ 利用空间频率写出的初相位统一的简谐平面波的波函数及其在$x O y$平面的分布$
E(vb(r),t)=E_0 exp{j[2pi(f_x x+f_y y+f_z z)-k v t+phi_0]}\
E(x,y,t)=E_0 exp{j[2pi(f_x x+f_y y)-k v t+phi_0]}
$
+ 把某一时刻具有相同相位的点的位置轨迹称为*波面*或*等相面*。*平面波*的等相面为平面，*球面波*的等相面为球面，*均匀*指等相面上振幅处处相等。波函数为余弦的均匀球面波称为*简谐均匀球面波*，$cal(k)=plus.minus 2pi/lambda$正负对应发散会聚，称为*传播数*,其电场表达式分列如下$
E(r,t)=1/r B(r-v t) $$
E(r,t)=E_0/r exp[i(cal(k) r-k v t + phi_0)]
$
+ 记$rho^2=(x-x_0)^2+(y-y_0)^2$，设$phi_0=0$，简谐均匀球面波在$x O y$平面的复振幅分布为$
E(x,y)=(E_0 exp[i cal(k) sqrt(rho^2+z_0^2)])/sqrt(rho^2+z_0^2)
$
+ 假设横向偏移远小于轴向距离，将$r=abs(z_0)sqrt(1+rho^2/z_0^2)$泰勒展开得$
r=abs(z_0)+rho^2/(2abs(z_0))-rho^4/(8abs(z_0)^3)+dots.c
$
+ 将简谐均匀球面波振幅分母中的$r$近似为$abs(z_0)$称为*傍轴近似*，此时简谐均匀球面波在$x O y$平面的振幅为常量$E_0/abs(z_0)$。$r$对相位的贡献是$abs(cal(k) r)=2pi r/lambda$，当$r$的第三项的对相位的贡献小于$pi/2$，也即对$r$的贡献小于$lambda/4$时，可用前两项代替$r$，称为*菲涅尔近似*。由于发散球面波$cal(k)>0,z_0<0$而会聚球面波$cal(k)<0,z_0>0$，此时可以改用$k$，仅通过$z_0$的正负区分二者，则$
r = abs(z_0)+(x^2+y^2)/(2abs(z_0))-(x x_0+y y_0)/abs(z_0)+(x_0^2+y_0^2)/(2abs(z_0))\
E(x,y)=E_0/abs(z_0)exp(-j k z_0)exp[-(j k)/(2z_0)(x^2+y^2)]exp[-(j k)/(2z_0)(x_0^2+y_0^2)]exp[(j k)/(z_0)(x x_0+y y_0)]
$
+ 当菲涅尔近似式中$r$的第四项的贡献小于$lambda/4$时，可忽略这一项，称为*夫琅禾费近似*。$
E(x,y)=E_0/abs(z_0)exp(-j k z_0)exp[-(j k)/(2z_0)(x^2+y^2)]exp[(j k)/(z_0)(x x_0+y y_0)]
$
+ *简谐均匀球面波复振幅的特点*是：二次项系数相等，不含交叉项，$exp[j k(x_0 x+y y_0)/z_0]$作为线性相位因子表示波面的倾斜，当$x_0=y_0=0$时，球面波对考察面$x O y$成为正入射，等相面与考察面的交迹成为一组同心圆环。
+ 记$m=sqrt(epsilon/mu)$，则*简谐均匀平面波的坡印亭矢量和光强计算公式*为$
vb(S)=1/mu vb(E)cprod vb(B)=m abs(vb(E)(vb(r),t))^2 vb(e)_vb(k) $#v(-0.35em)$
I=abs(expval(vb(S)))=1/2 m abs(vb(E)(vb(r)))^2
$
== 电磁波的宏观偏振性
+ 以$vb(k)$的方向为$z$轴，简谐均匀平面波的电场可以分解为$E_x (z,t)$和$E_y (z,t)$#v(0.2em)$
E_x (z,t)&=E_(x 0)exp[j(k z-k v t+phi_(x 0))]\
E_y (z,t)&=E_(y 0)exp[j(k z-k v t+phi_(y 0))]
$#v(0.1em)
+ 单个原子的单次自发辐射可视为*准单色窄带信号*，在远场局部区域可近似为$
vb(E) (vb(r),t)&=vb(E)_0 (t)exp[j(vb(k)dprod vb(r)-omega_0 t+phi_0(t))]\
E_x (z,t)&=E_(x 0)(t)exp[j(k z-omega_0 t+phi_(x 0)(t))]\
E_y (z,t)&=E_(y 0)(t)exp[j(k z-omega_0 t+phi_(y 0)(t))]\
$#v(0.1em)
+ 对于普通光源发出的光波，光源包含大量彼此独立的发光原子，每个原子的发光过程是间断的，持续时间极短，且各次发出的光波振幅、振动方向和初相位都在随机变化。也就是说，任意两个不同的发光原子，或同一原子任意两次发出光波的$x$分量和$y$分量在振幅和相位上都不存在关联性，并且在任意一段可实现的观察时间内，光波扰动在垂直于$vb(k)$的任意方向上的振幅相等，不存在占优势的方向，这种光波称为*自然光*或*非偏振光*。
+ 如果使自然光经历某种各向异性过程，使$vb(E)$的$x,y$分量振幅和初相位之间产生如下式所表示的关联性，则$vb(E)$矢量的矢端必定在某规则曲线上运动，并且其扰动在某些情况下还存在一个占优势的方向，这样的光波称为*偏振光*或*完全偏振光*。#v(0.1em)$
(E_(y 0) (t))/(E_(x 0) (t))=C\
phi_(y 0) (t)-phi_(x 0) (t)=C
$#v(0.1em)
+ 介于自然光和完全偏振光之间，还存在*部分偏振光*，它可看作同向传播的偏振光和自然光非相干叠加的结果。由于包含自然光成分，$vb(E)$的振幅和振动方向将随$t$的变化而随机变化；又由于包含完全偏振光成分，所以存在一个占优势的振动方向。
+ *总偏振度*定义为部分偏振光中完全偏振部分的光强与总光强的比$
P=(I_P)/(I_P+I_N)
$
== 介质的色散与损耗 介质界面上的折反射
+ 无源理想介质中的电磁波解容易推广到有色散的情形。此时$epsilon,mu$是$omega$的函数。进一步引入欧姆损耗$sigma!=0$，仍可得到类似的亥姆霍兹方程$
nabla^2 dot(tilde(vb(E)))+omega^2 mu (epsilon+i sigma/omega) dot(tilde(vb(E)))=0
$
+ 可将欧姆损耗写入复介电常数$dot(epsilon)$中$
dot(epsilon)=epsilon+i sigma/omega
$
+ 类似地，可将极化损耗和磁化损耗也写入到复介电常数和复磁导率中$
dot(epsilon)=epsilon'+i epsilon'', dot(mu)=mu'+i mu''
$
+ 由色散关系知，$epsilon,mu$为复数时，$n,vb(k)$也成为复数。复折射率的虚部称为*消光系数*。复波矢称为*传播常数*，其实部和虚部分别称为*相位常数*和*衰减常数*。$
dot(n)=n'+i n'',dot(vb(k))=vb(beta)+i vb(alpha) $$
k=omega/c n-> beta=omega/c n' and alpha=omega/c n''
$
+ 由电场切向分量在介质界面的连续性，可得到入射波、反射波与折射波的$omega,k_x,k_y$的连续性。再利用色散关系就得到$
k'=k, k''=n_2 k_0=n_2/n_1 k
$
+ 由$k_x,k_y$的连续性可知，三个波矢都位于$(k_x,k_y,0)$与$z$轴正交得到的平面也即入射面内，且三个波矢与z轴的夹角满足以下关系，这就是*折反射定律*#v(0.1em)$
sin theta=sin theta',n_1sin theta=n_2 sin theta''
$
+ 在介质界面上，简谐平面波可分解为电场垂直于入射面的*$s$偏振*分量和电场平行于入射面的*$p$偏振*分量，前者电场平行于介质界面，称为*TE极化*，后者磁场平行于介质界面，称为*TM极化*。这两种偏振分量的入射光经过折反射后振动状态不变，是系统的本征振动。分别写这两种分量的电磁场切向边值关系，磁场用$H=m E$表示，采用$E,E',E''$切向方向一致的符号约定#v(-0.25em)$
(E_p+E'_p)cos theta&=E''_p cos theta''\
m_1(E_s-E'_s)cos theta&=m_2 E''_s cos theta''\
E_s+E'_s&=E''_s\
m_1(E_p-E'_p)&=m_2 E''_p
$
+ 光波矢量的振动方向与入射面的夹角定义为*振动方位角*$tan beta=E_s/E_p$$
abs(vb(E)_s)=abs(vb(E))sin beta,abs(vb(E)_p)=abs(E)cos beta
$
+ *反射系数*$r$和*透射系数*$t$包含相位，因此*菲涅尔公式*说明，对于无源理想介质，透射不引起相位变化，部分反射引起的相位变化只能为$0$或$pi$。反射波相对于入射波发生$pi$相位变化的情况称为*$pi$相位跃变*或*半波损失*。$
r_s&=E'_s/E_s&&=(m_1 cos theta-m_2 cos theta'')/(m_1 cos theta+m_2 cos theta'')\
t_s&=E''/E_s&&=(2m_1 cos theta)/(m_1 cos theta+m_2 cos theta'')\
r_p&=E'_p/E_p&&=(-m_2 cos theta+m_1 cos theta'')/(m_2 cos theta+m_1 cos theta'')\
t_p&=E''_p/E_p&&=(2m_1 cos theta)/(m_2 cos theta+m_1 cos theta'')
$
+ 对非铁磁性介质($mu approx mu_0$)，$m$可替换为$n$，因此可用折射定律进一步化简$
r_s&=-sin(theta-theta'')/sin(theta+theta''),&t_s&=(2cos theta sin theta'')/(sin(theta+theta'')),\
r_p&=-tan(theta-theta'')/tan(theta+theta''),&t_p&=(2cos theta sin theta'')/(sin(theta+theta'')cos(theta-theta''))
$
+ 当入射角满足$theta+theta''=pi/2$时，不论入射波的偏振状态如何，反射波的$p$分量振幅都为零，称为*布儒斯特定律*。满足该条件的入射角$theta_B=arctan(n_2/n_1)$称为*布儒斯特角*。对于$n_1>n_2$的情况，存在满足$theta''=pi/2$的入射角$theta_c=arcsin(n_2/n_1)$，称为*全反射临界角*。
+ 当入射光为自然光时，由于$p$分量和$s$分量的反射系数随入射角的变化规律不同，反射光中$p$分量和$s$分量的振幅比和强度比将随入射角变化。在一般情况下，存在一个占优势的方向，因此是部分偏振光。此时其偏振度$
p_r=abs((I_(r s)-I_(t p))/(I_(t s)+I_(r p)))=abs((r_s^2-r_p^2)/(r_s^2+r_p^2))=abs((cos^2(theta-theta'')-cos^2(theta+theta''))/(cos^2(theta-theta'')+cos^2(theta+theta'')))
$
+ *反射率*$R$和*透射率*$T$满足能量守恒定律$R+T=1$，且该式对$s$分量和$p$分量分别成立。设入射波中$s,p$分量的光强之比为$alpha$ (线偏振光满足$alpha=tan^2 beta$)，其计算公式如下$
I_s=1/2 m_1 abs(vb(E)_s (vb(r)))^2,I'_s=1/2 m_1 abs(vb(E)'_s (vb(r)))^2,I''_s=1/2 m_2 abs(vb(E)''_s (vb(r)))^2\
W_s=I_s A,W'_s=I_s A', W''_s=I_s A''\
R_s=W'_s/W_s=abs(r_s)^2,T_s=W''_s/W_s=(m_2 cos theta'')/(m_1 cos theta)abs(t_s)^2
$$
R=(W'_s+W'_p)/(W_s+W_p)=(alpha R_s+R_p)/(1+alpha),T=(W''_s+W''_p)/(W_s+W_p)=(alpha T_s+T_p)/(1+alpha)
$
+ $n_1<n_2$，即由光疏介质入射到光密介质的情形，此时的反射称为*外反射*
    + 透射波的振幅随入射角的增大而减小，在*掠入射*(入射角接近直角)时趋于$0$；
    + 反射波的$s$分量振幅随入射角增大而增大，在掠入射时趋于$1$；$p$分量振幅在入射角小于布儒斯特角时随入射角增大而减小，入射角大于布儒斯特角时随入射角增大而增大，在掠入射时趋于$1$。#v(-0.5em)#figure(image("../img/rt.png"))#v(-0.5em)
+ $n_1>n_2$，即由光密介质入射到光疏介质的情形，此时的反射称为*内反射*
    + 入射角小于全反射临界角时
        + 透射波的振幅大于入射波且随入射角增大而增大；
        + 反射波的$s$分量振幅随入射角增大而增大；$p$分量振幅在入射角小于布儒斯特角时随入射角增大而减小，入射角大于布儒斯特角时随入射角增大而增大。
    + 入射角大于全反射临界角时，入射波的能量全部被反射回到光密介质，称为*全反射*。
+ 全反射时由$sin theta>n_2/n_1$知$sin theta''>1$，$cos theta''=j Gamma$，此时反射波存在非$pi$的相位跃变。
+ 全反射时的透射波称为*倏逝波*，设入射面与$x$轴平行，其波函数为#v(0.2em)$
vb(E)''_s=t_s (0,1,0) E_(s 0)exp(-Gamma n_2 k_0 z)exp[j(k_x x-omega t)]\
vb(E)''_p=t_p (j Gamma, 0,k_x/(n_2 k_0)) E_(p 0) exp(-Gamma n_2 k_0 z)exp[j(k_x x-omega t)]
$
+ 倏逝波的相位沿$x$轴传播，振幅沿$z$轴指数衰减，属于简谐非均匀平面波，不再是横波，尽管$vb(k) dprod vb(E)=0$，但电场与传播方向并不垂直；$p$分量不再是线偏振，而是椭圆偏振。
+ 可以通过两个光密介质之间间隔光疏介质薄层的方法，将倏逝波转化为均匀波，此时全反射失效，称为*受抑全反射*。受抑全反射可用于可调分束器和波导输入耦合。
+ 可以用$p$分量在布儒斯特角两侧反向的性质结合正入射时的菲涅尔公式判断相位变化。需要注意的是，$s$分量的相位跃变指的是电场振动方向是否相反，而$p$分量的相位跃变取决于符号约定，因为入射波和反射波$p$分量电场的振动方向一般并不平行。对于平行的情况，也即*正入射和掠入射*，其结论与$s$分量相同，即外反射跃变，内反射无跃变。$
r=(n_1-n_2)/(n_1+n_2),space t=(2n_1)/(n_1+n_2)
$
+ *电磁波的矢量性*体现在两个方面：电磁波在各点的振动，以及电磁波的传播。