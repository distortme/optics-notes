#import "/note-temp/note.typ": *
= 共轴球面系统的物像关系
== 单透镜成像规律
#figure(
  table(
  columns: 4,
  table.header([物距], [像距], [成像性质], [实际应用]),
  $l=-infinity$, $l'=f'$, [倒立缩小实像], [望远物镜],
  [$-infinity<l<2f$（I）], [$f'<l'<2f'$（I$'$）], [倒立缩小实像], [照相物镜],
  $l=2f$, $l'=2f'$, [倒立等大实像], [制版物镜],
  [$2f<l<f$（II）], [$2f'<l'<infinity$（II$'$）], [倒立放大实像], [投影物镜、显微物镜],
  $l=f$, $l'=infinity$, [成像在无穷远], [平行光管物镜],
  [$f<l<0$（III）], [$-infinity<l'<0$（III$'$）], [正立放大虚像], [放大镜、目镜],
  $l=0$, $l'=0$, [正立等大实像], [场镜],
  [$0<l<infinity$（IV）], [$0<l'<f'$（IV$'$）], [正立缩小实像], [组合成像],
  ),
  caption: [正透镜成像规律]
)
#figure(
  cetz.canvas({
    import cetz.draw: *
    line((-4, -0.3), (4, -0.3))
    line((0, 0.5), (0, -1.1))
    line((-0.05, 0.3), (0, 0.5))
    line((0.05, 0.3), (0, 0.5))
    line((-0.05, -0.9), (0, -1.1))
    line((0.05, -0.9), (0, -1.1))
    line((0, -1.5), (0, -2.2))
    line((0, -2.5), (0, -3.2))
    for i in range(2) {
      let j = i + 1
      line((j, -0.3), (j, -0.15))
      line((-j, -0.3), (-j, -0.15))
    }
    content((-2, -0.6), $2F$)
    content((-1, -0.6), $F$)
    content((1, -0.6), $F'$)
    content((2, -0.6), $2F'$)
    content((-3, -1.85), [I])
    content((-1.5, -1.85), [II])
    content((-0.5, -1.85), [III])
    content((2, -1.85), [IV])
    content((-1.95, -2.85), [III$'$])
    content((0.55, -2.85), [IV$'$])
    content((1.55, -2.85), [I$'$])
    content((3.05, -2.85), [II$'$])
    line((-4, -1.5), (4, -1.5))
    line((-4, -2.2), (4, -2.2))
    line((-4, -2.5), (4, -2.5))
    line((-4, -3.2), (4, -3.2))   
    line((-2, -1.5), (-2, -2.2))
    line((-1, -1.5), (-1, -2.2))
    line((1, -2.5), (1, -3.2))
    line((2, -2.5), (2, -3.2))
  }),
  caption: [正透镜示意图]
)
#v(0.5em)
#figure(
  table(
  columns: 3,
  table.header([物距], [像距], [成像性质]),
  $l=-infinity$, $l'=f'$, [正立缩小虚像],
  [$-infinity<l<0$（I）], [$f'<l'<0$（I$'$）], [正立缩小虚像],
  $l=0$, $l'=0$, [正立等大实像],
  [$0<l<f$（II）], [$0<l'<infinity$（II$'$）], [正立放大实像],
  $l=f$, $l'=infinity$, [成像在无穷远],
  [$f<l<2f$（III）], [$-infinity<l'<2f'$（III$'$）], [倒立放大虚像],
  $l=2f$, $l'=2f'$, [倒立等大虚像],
  [$2f<l<infinity$（IV）], [$2f'<l'<f'$（IV$'$）], [倒立缩小虚像],
  ),
  caption: [负透镜成像规律]
)
#figure(
  cetz.canvas({
    import cetz.draw: *
    line((-4, -0.3), (4, -0.3))
    line((0, 0.5), (0, -1.1))
    line((-0.05, 0.7), (0, 0.5))
    line((0.05, 0.7), (0, 0.5))
    line((-0.05, -1.3), (0, -1.1))
    line((0.05, -1.3), (0, -1.1))
    line((0, -1.5), (0, -2.2))
    line((0, -2.5), (0, -3.2))
    for i in range(2) {
      let j = i + 1
      line((j, -0.3), (j, -0.15))
      line((-j, -0.3), (-j, -0.15))
    }
    content((-2, -0.6), $2F'$)
    content((-1, -0.6), $F'$)
    content((1, -0.6), $F$)
    content((2, -0.6), $2F$)
    content((-2.95, -2.85), [III$'$])
    content((-1.45, -2.85), [IV$'$])
    content((-0.45, -2.85), [I$'$])
    content((2.05, -2.85), [II$'$])
    content((-2, -1.85), [I])
    content((0.5, -1.85), [II])
    content((1.5, -1.85), [III])
    content((3, -1.85), [IV])
    line((-4, -1.5), (4, -1.5))
    line((-4, -2.2), (4, -2.2))
    line((-4, -2.5), (4, -2.5))
    line((-4, -3.2), (4, -3.2))   
    line((-2, -2.5), (-2, -3.2))
    line((-1, -2.5), (-1, -3.2))
    line((1, -1.5), (1, -2.2))
    line((2, -1.5), (2, -2.2))
  }),
  caption: [负透镜示意图]
)
== 共轴球面系统中的光路计算公式
#grid(
  columns: (1fr, 1fr),
  column-gutter: -6em,
  align(center, cetz.canvas({
    import cetz.draw: *
    scale(2)
  // ---- 几何参数 ----
  let n = 1.5
  let np = 1.85
  let r = 1
  let L = 2.3
  let U = 30deg
  let sinI = (L - r) * calc.sin(U) / r
  let I = calc.asin(sinI)
  let sinIp = n * sinI / np
  let Ip = calc.asin(sinIp)
  let Up = U + I - Ip
  let sinUp = calc.sin(Up)
  let Lp = r + r * sinIp / sinUp
  let O = (0, 0)
  let C = (r, 0)
  let A = (L, 0)
  let Ap = (Lp, 0)
  let P = (r - r * calc.cos(I+U), r * calc.sin(I+U))
  // 函数
  let add(A, B, a, b) = (a*A.at(0)+b*B.at(0), a*A.at(1)+b*B.at(1))
  let point(my_point, my_label, a, b) = {
    circle(my_point, radius: 0.03, fill: black)
    content((my_point.at(0) - a, my_point.at(1) - b), my_label)
  }
  // 点
  point(O, $O$, 0.08, 0.2)
  point(C, $C$, 0.08, 0.2)
  point(A, $A$, 0.08, 0.2)
  point(Ap, $A'$, 0.08, 0.2)
  point(P, $P$, -0.1, -0.2)
  // 球面
  arc(
    O,
    start: 180deg,
    stop: 0deg,
    radius: r,
    stroke: (thickness: 0.5pt)
  )
  // 光轴
  line((-1, 0), (3, 0), stroke: (dash: "dashed", thickness: 0.5pt), name: "U")
  // 法线
  line(add(C, P, -0.7, 1.7), P, stroke: (thickness: 0.5pt, dash: "dashed"), name: "N")
  line(P, C, stroke: (thickness: 0.5pt, dash: "dashed"), name: "Np")
  // 入射光线
  line(add(A, P, -0.7, 1.7), add(A, P, -0.3, 1.3), stroke: (thickness: 0.8pt), mark: (end: ">", scale: 0.7), fill: black)
  line(add(A, P, -0.6, 1.6), P, stroke: (thickness: 0.8pt), name: "I1")
  line(P, A, stroke: (thickness: 0.5pt, dash: "dashed"), name: "I2")
  // 折射光线
  line(P, add(P, Ap, 0.3, 0.7), stroke: (thickness: 0.8pt), mark: (end: ">", scale: 0.7), fill: black, name: "Ip1")
  line(add(P, Ap, 0.4, 0.6), Ap, stroke: (thickness: 0.8pt), name: "Ip2")
  // 角度弧
  cetz.angle.angle("N.end", "N.start", "I1.start", radius: 0.2, stroke: (thickness: 0.5pt))
  content((P.at(0) - 0.18, P.at(1) + 0.25), $I$)
  cetz.angle.angle("Np.start", "Np.end", "Ip1.end", radius: 0.26, stroke: (thickness: 0.5pt))
  content((P.at(0) + 0.2, P.at(1) - 0.35), $I'$)
  cetz.angle.angle("I2.end", "I2.start", "U.start", radius: 0.2, stroke: (thickness: 0.5pt))
  content((A.at(0) - 0.3, A.at(1) + 0.13), $U$)
  cetz.angle.angle("Ip2.end", "Ip2.start", "U.start", radius: 0.17, stroke: (thickness: 0.5pt))
  content((Ap.at(0) - 0.3, Ap.at(1) + 0.13), $U'$)
  // 文字
  content(
    (-0.07, 0.5),
    [$ overline(O A)=L\ overline(O A')=L'\ overline(O C)=overline(P C)=R $<->],
    anchor: "center"
  )
  content(
    (2.5, 1.2),
    [$ triangle A P C\ triangle A'P C $<->],
    anchor: "center"
  )
  })),
  [
    $ (sin I)/(L-r)=(sin U)/r $<光路计算1>
    $ n sin I=n'sin I' $
    $ I+U=I'+U' $
    $ (sin I')/(L'-r)=(sin U')/r $
    $ U_2=U'_1, L_2=L'_1-d_1 $
  ]
)
== 符号规则
为使公式能普遍适用于各种情况, 规定符号规则如下. 
线段由左向右为正, 由下向上为正; 角度以锐角度量, 顺时针为正, 逆时针为负.
#v(0.5em)
#figure(
  table(
    columns: 4,
    table.header([参量], [符号], [起始], [终止]),
    [球面半径], $r$, [球面顶点], [球心],
    [入射高度], $h$, [光轴], [光线在球面上的投射点],
    [物高], $y$, [光轴], [轴外物点],
    [物方焦距], $f$, [物方主点], [物方焦点],
    [焦物距], $x$, [物方焦点], [轴上物点],
    [物距], $L$, [物方主点], [轴上物点],
    [光组主面间隔], $d$, [前一个像方主点], [下一个物方主点],
    [光学间隔], $Delta$, [前一个像方焦点], [下一个物方焦点],
    [光组主点间距], $a$, [系统物方主点], [系统像方主点],
    [物方焦点位置], $x_F$, [前组物方焦点$F_1$], [组合系统物方焦点$F$],
    [物方焦截距], $l_F$, [光学系统的第一个光学表面顶点], [光学系统的物方焦点],
    [入射角], $I$, [入射光线], [法线],
    [物方孔径角], $U$, [光轴], [轴上物点的边缘光线],
    [物方视场角], $omega$, [光轴], [轴外物点的主光线],
  ),
  caption: [符号规则]
)
#v(0.4em)
== 球面近轴范围内的成像性质、近轴光路计算公式
球面成像并不符合理想. 光线离光轴很近时, 角度的正弦近似于角度. 位于近轴区域内的物点, 利用近轴光线成像时, 近似符合点对应点的理想成像关系.
$ (i)/(l-r)=u/r $<光路计算3>
$ n i=n'i' $
$ i+u=i'+u' $
$ i'/(l'-r)=u'/r $
$ u_2=u'_1, l_2=l'_1-d_1 $
上式的光线坐标以$(l, u)$形式给出. 光线平行于光轴入射时$l=oo$, 可用下式代替@eqt:光路计算3. 需要注意此式只对平行于光轴入射的光线成立. 
$ sin I=h/r->i=h/r $<光路计算4>
一般情况下, 光线坐标以$(h,u)$形式给出时, $h$满足的是以下式子
$ h=l u=l'u' $
可以通过该式将光线坐标转换为$(l,u)$形式. 反之可给出$(h, u)$形式的近轴光路计算公式
$ n'u'-n u=h/r (n'-n) $
$ u_2=u'_1,h_2=h_1-d_1u'_1 $
== 近轴光学的基本公式和它的实际意义
若不关心具体光线, 而只关心物像关系, 消去近轴光路计算公式中的中间变量, 得到
$ n'/l'-n/l=(n'-n)/r $<a>
$ beta=y'/y=(l'-r)/(l-r)=(n l')/(n'l) $<b>
$ l_2=l_1-d_1, y_2 = y'_1 $
称为近轴光学基本公式. 其中, @eqt:a 为单个折射球面的物像位置关系式, @eqt:b 为单个折射球面的物像大小关系式. 前者的另一常用形式是被称为阿贝不变式的下式
$ n(1/l-1/r)=n'(1/l'-1/r) $
对于近轴区域以外的物体, 应用近轴公式计算出的像称为理想像. 理想像可作为衡量实际光学系统成像质量的标准, 也可近似确定实际光学系统所成像的位置和大小. 
== 共轴理想系统的主平面、焦点和节点
+ *主点与主平面*. $beta=1$的一对共轭面称为主平面, 其中物平面称为物方主平面, 像平面称为像方主平面. 其与光轴的交点分别称为物方主点$H$和像方主点$H'$.
+ *主平面的性质*. 物空间任意光线与物方主平面的交点, 与其共轭点到光轴的距离相等.
+ *焦点与焦平面*. 无限远的轴上物点所对应的像点仍在光轴上, 称为像方焦点$F'$. 通过像方焦点并垂直于光轴的平面称为像方焦平面. 类似地可定义物方焦点$F$和物方焦平面.
+ *焦点与焦平面的性质*. 平行于光轴入射的光线, 其共轭光线必经过$F'$; 和光轴成一定夹角的平行光束, 通过光学系统后必相交于像方焦平面上一点. $F$和物方焦平面有类似性质.
+ 主平面是一对基面, 两个焦点与其对应的无穷远点是两对基点, 它们可以确定完全一个共轴理想光学系统的成像性质, 因此常用主平面与焦点位置来代表光学系统.
+ 中心厚边缘薄, $f'>0$的透镜为正透镜, 其出射光线相对入射光线折向光轴, 称汇聚透镜. 中心薄边缘厚, $f'<0$的透镜为负透镜, 其出射光线相对入射光线向外偏折, 称发散透镜. 
+ 单球面的两个主点重合, 位于球面顶点; 单反射球面的两个焦点重合, 位于球心与主点连线的中点, 即$f'=f=r/2$; 单折射球面的两个焦距由以下焦距公式给出$ f=-(n r)/(n'-n),f'=(n'r)/(n'-n) $#v(0.3em)
+ *节点与节平面*. $gamma=1$的一对共轭面称为节平面，其中物平面称为物方节平面, 像平面称为像方节平面. 其与光轴的交点分别称为物方节点$J$和像方节点$J'$.
+ *节点的性质*. 经过$J$的光线与其经过$J'$的共轭光线平行. 物方节点的焦物距等于像方焦距, 像方节点的焦像距等于物方焦距. 即$x_J=f',x'_J'=f$. 当$n'=n$时, 节点与主点重合.
+ 利用节点的性质可以测定光学系统的基点位置. 将一束平行光沿光轴入射, 汇聚于$F'$. 绕光轴上的点水平摆动光学系统. 当且仅当转轴在$J'$处时, 由于入射光的方向不变, $J'F'$的方向也不变, 因此$F'$不会水平摆动. 这样就得到了$J'$的位置. 反向重复可得到$J$的位置. 需要注意的是, 摆动后的$F'$已不再是像方焦点, 也不是像点, 也不在摆动后的光轴上. 摆动后的像点位于$J'F'$与新的焦平面的交点处, 也就是后移了.
+ 计算共轴球面系统主平面和焦点位置时, 任取入射高度$h_1$, 先使用@eqt:光路计算4 计算入射角, 然后使用光路计算公式求得出射光线坐标$(l'_K, u'_K)$, 则$l'_F'=l'_K, f'=h_1/u'_K$. 物方同理.
// #v(-0.5em)
== 共轴理想系统物像关系式
// #v(-0.5em)
#figure(
  table(
    columns: 3,
    table.header($x=l-f,x'=l'-f'$, [牛顿公式], [高斯公式]),
    [物像位置关系式], $x x'=f f'$, $f'/l'+f/l=1$,
    $n'=n$,$x x'=-f'^2$, $1/l'-1/l=1/f'$,
    [物像大小关系式/垂轴放大率$beta=y'/y$], $-f/x=-x'/f'$, $-f l'/f'l$,
    $n'=n$, $f'/x=-x'/f'$, $l'/l$,
    [轴向放大率$alpha=dif x'/dif x=dif l'/dif l$], $-x'/x$, $-f l'^2/f'l^2$,
    $n'=n$, $-x'/x$, $l'^2/l^2$,
    [角放大率$gamma=tan U'/tan U$], $x/f'=f/x'$, $l/l'$,
    $n'=n$, $x/f'=-f'/x'$, $l/l'$
  ),
  caption: [牛顿公式与高斯公式]
)
#v(0.8em)
+ 三种放大率之间的关系. $beta=alpha gamma$.
+ 物像空间不变式. $J=n y tan U=n'y'tan U'$. 注意$U$对应轴上物点发出的边缘光线.
+ 物方焦距和像方焦距的关系. $f'/f=-n'/n$. 
+ 无限远物(像)的像(物)高无法用物像大小关系式求得, 此时使用下式
$ y'=f tan omega, y=f' tan omega' $
// #v(-0.5em)
== 共轴理想光学系统的组合
// #v(-0.5em)
+ 焦点位置公式. $x_F=f_1 f'_1/Delta,x'_F'=-f_2 f'_2/Delta$.
+ 焦距公式. $f=f_1f_2/Delta,f'=-f'_1f'_2/Delta$.
+ 光组主面间隔与光学间隔的关系. $Delta=d-f'_1+f_2$.
+ 光焦度(像方焦距的倒数)公式. $n_3 phi=n_2 phi_1+n_3 phi_2-n_3d phi_1phi_2$.
+ 平行光束经过光学系统后是会聚还是发散, 不取决于光焦度而取决于像方焦点的位置. $l'_F'=f'_2+x'_F'=f'_2(Delta-f_2)/Delta<0$则发散, 反之则会聚. 换言之, 看目镜是凸透镜还是凹透镜, 目镜和目镜的物方焦点位于物镜像方焦点之后还是之前.
+ 复杂组合系统中基于$(h,U)$光线坐标的光路计算公式如下$ n'tan U'-n tan U=n' h/f' $$ U_2=U'_1,h_2=h_1-d_1 tan U'_1 $
+ 计算系统主平面和焦点位置时, 任取入射高度$h_1$, 使用上方的光路计算公式求$(h_1, 0)$的出射光线$(h_K, tan U'_K)$, 则$l'_F'=h_K/tan U'_K, f'=h_1/tan U'_K$.
+ 当$d<<r_2-r_1$时, 有近似的薄透镜公式$ 1/f'=(n-1)(1/r_1-1/r_2) $$ l_H=(-r_1 d)/n(r_2-r_1), l'_H'=(-r_2 d)/n(r_2-r_1) $$ a=d-l_H+l'_H'=(n-1)/n d $
== 共轴球面理想系统的矩阵公式
+ 记$R=mat(n tan U; h), R'=mat(n'tan U'; h)$为入射光线与折射光线, $M=mat(1, (n'-n)/r; 0, 1)$为球面折射矩阵, 记$T_1=mat(1,0;-d_1/n'_1, 1)$为过渡矩阵, 则光路计算公式为$R'=M R, R_2=T_1R'_1$. 
+ 对于$K$个球面构成的共轴球面系统, 有$R'_K=M R_1$, 其中$M=M_K T_(K-1)dots.c T_1M_1$称为高斯矩阵. 设$M=mat(A,B;C,D)$, 则$det M=1$, $M^(-1)=mat(D, -B; -C, A)$.
+ 高斯矩阵与主平面和焦点的关系$ f=-n_1/B, f'=n'_K/B $$ l_F=-(n_1 A)/B, l'_F'=(n'_K D)/B $$ l_H=l_F-f, l_H=l_F-f $$ A=l_F/f, B=n'_K/f'=-n_1/f,C=(l_F l'_F'-f f')/(n'_K f),D=l'_F'/f' $
+ 用高斯矩阵表示的共轭面关系式. $mat(1; l'_K/n'_K)=beta M mat(1; l_1/n_1)$.
