#import "/note-temp/note.typ": *
#let mysinc(x) = if x == 0 { 1.0 } else { calc.sin(calc.pi * x) / (calc.pi * x) }
#let bessel-j1(x) = {
  let ax = calc.abs(x)
  if ax < 1e-15 { return 0.0 }

  if ax < 8.0 {
    let y = x * x
    let r = (72362614232.0, -7895059235.0, 242396853.1,
             -2972611.439, 15704.48260, -30.16036606)
    let s = (144725228442.0, 2300535178.0, 18583304.74,
             99447.43394, 376.9991397, 1.0)
    let rp = 0.0
    let sp = 0.0
    for i in range(6) {
      rp = rp * y + r.at(5 - i)
      sp = sp * y + s.at(5 - i)
    }
    return x * rp / sp
  } else {
    let z = 8.0 / ax
    let y = z * z
    let xx = ax - 2.356194491 
    let p = (1.0, 0.183105e-2, -0.3516396496e-4,
             0.2457520174e-5, -0.240337019e-6)
    let q = (0.04687499995, -0.2002690873e-3, 0.8449199096e-5,
             -0.88228987e-6, 0.105787412e-6)
    let pp = 0.0
    let qp = 0.0
    for i in range(5) {
      pp = pp * y + p.at(4 - i)
      qp = qp * y + q.at(4 - i)
    }
    let result = calc.sqrt(0.636619772 / ax) * (calc.cos(xx) * pp - z * calc.sin(xx) * qp)
    return if x < 0 { -result } else { result }
  }
}
#let jinc(x) = if x == 0 { 1 } else { 2*bessel-j1(calc.pi * x) / (calc.pi*x) }
#let myfigure = place(center, dx: -0.08em, dy: 0.32em, cetz.canvas(length: 2.5em, {
    import cetz.draw: *
    import cetz-plot: *
    set-style(axes: (
        grid: (stroke: gray + 0.3pt),
        stroke: black + 0.8pt,
    ))
    plot.plot(
        size: (8, 5),
        x-min: -5, x-max: 5,
        y-min: -1, y-max: 1.5,
        x-tick-step: 1,
        y-tick-step: 0.5,
        x-grid: "both",
        y-grid: "both",
        x-label: none,
        y-label: none,
        legend: "inner-north-east",
        {
        plot.add(
            domain: (-5, 5),
            samples: 500,
            x => mysinc(x),
            label: $sinc(x)$,
        )
        plot.add(
            domain: (-5, 5),
            samples: 500,
            x => bessel-j1(x),
            label: $J_1(x)$,
        )
        plot.add(
            domain: (-5, 5),
            samples: 500,
            x => jinc(x),
            label: $"jinc"(x)$,
        )
        }
    )
})
)
= 相关的数学和补充
+ 傅里叶变换及其常用性质(采用正变换约定，衍射需要使用负变换约定)$
scr(y)(f)=scr(F)[y(x)]=integral_(-oo)^(+oo) y(x)exp(j 2pi f_x x)dif x\
y(x)=scr(F)^(-1)[scr(y)(f)]=integral_(-oo)^(+oo) scr(y)(f_x)exp(-j 2pi f_x x)dif f_x\
scr(F)[y(x/a)]=a scr(y)(a f_x)\
scr(F)[y(x-x_0)]=scr(y)(x)exp(j 2pi f_x x_0)\
scr(F)[y(x)exp(-j 2pi f_0x)]=scr(y)(f_x-f_0)\
scr(F)[scr(y)(f)]=y(-x)
$
+ 常见函数及其常见性质$
    sinc(x)=sin(pi x)/(pi x),space sinc(0)=1,space sinc(1)=0\
    "rect"(x)=cases(1", "abs(x)<1"/"2, 0", "abs(x)>1"/"2)\
    scr(F)["rect"(x)]=sinc(f_x)\
    "tri"(x)=cases(1-abs(x)&", "abs(x)<=1,0&", "abs(x)>1)\
    scr(F)["tri"(x)]=sinc^2(f_x)\
    "circ"(x)=cases(1&", "x<=1,0&", "x>1)\
    "jinc"(x)=(2J_1(pi x))/(pi x), space "jinc"(0)=1, space "jinc"(1.22)=0 $#v(0.5em)#myfigure#v(15.5em)$
    scr(F)["circ"(r/R)]=pi R^2"jinc"(2 R rho)=pi R^2 (2J_1(2pi R rho))/(2pi R rho), space rho^2=f_x^2+f_y^2\
    x!=0->delta(x)=0, integral_(0-)^(0+) delta(x)dif x=1\
    scr(F)[delta(x)]=1\
    "comb"(x)=sum_(n=-oo)^oo delta(x-n) $$
    scr(F)["comb"(x)]= "comb"(f_x)\
    delta(x/d-n)=d delta(x-n d)\
    1/d"comb"(x/a)=sum_(n=-oo)^oo delta(x-n d)
$
+ 光栅的截断约定问题。对于缝数为$N$的光栅，简单用$["rect"(xi/a)*"comb"(xi/d)]"rect"(xi/N d)$进行截断的后果是，当$N$为偶数时两侧实际上出现了半缝，从而计算出的结果需要在$N$为奇数的结果上乘以$cos(pi N d f_xi)$。为了获得正确的结果，实际上应该将$"comb"$平移$d/2$，以截取中心对称的$N$个完整缝。但是最终得到的结果实际与$N$为奇数的结果相同，因此实际操作中默认$N$为奇数即可。对于$N$为奇数的情形，有$
"comb"(x)*N sinc (N x)=sin(pi N x)/sin(pi x)
$#cetz.canvas(length: 1.42cm, {
  import cetz.draw: *

  let d = 1.0
  let a = 0.4
  let N = 2
  let W = N * d / 2   // 窗口半宽 = Nd/2 = 1
  let gap = 5.9

  // 画一个光栅图形：offset-x 是整体水平偏移，shift 是缝阵列相对原点的平移量
  let draw-grating(offset-x, shift) = {
    let x0 = offset-x

    // x 轴
    line((x0 - 2.7, 0), (x0 + 2.7, 0), stroke: 0.6pt)

    // 窗口 rect(xi / (N d))
    rect(
      (x0 - W, 0), (x0 + W, 1.2),
      stroke: (paint: blue, thickness: 1.2pt),
      fill: blue.transparentize(93%),
    )

    // 缝：中心在 x0 + n*d + shift，宽 a
    for n in (-2, -1, 0, 1, 2) {
      let xc = x0 + n * d + shift
      let xL = xc - a / 2
      let xR = xc + a / 2
      let vL = calc.max(xL, x0 - W)
      let vR = calc.min(xR, x0 + W)

      // 窗口内的可见部分：实心红
      if vR > vL {
        rect(
          (vL, 0), (vR, 1.0),
          stroke: none,
          fill: red.transparentize(45%),
        )
      }
      // 被窗口切掉的部分：红色虚线框
      if xL < x0 - W {
        rect(
          (xL, 0), (x0 - W, 1.0),
          stroke: (paint: red, thickness: 0.7pt, dash: "dashed"),
          fill: none,
        )
      }
      if xR > x0 + W {
        rect(
          (x0 + W, 0), (xR, 1.0),
          stroke: (paint: red, thickness: 0.7pt, dash: "dashed"),
          fill: none,
        )
      }
    }

    // 缝中心处的红色小刻度（帮助看缝中心位置）
    for n in (-2, -1, 0, 1, 2) {
      let xc = x0 + n * d + shift
      line((xc, 0), (xc, -0.12), stroke: (paint: red, thickness: 0.8pt))
    }

    // 整 d 的 x 轴刻度与标签
    let a = ($-2d$, $-d$, $0$, $d$, $2d$)
    for n in (-2, -1, 0, 1, 2) {
      line((x0 + n * d, 0), (x0 + n * d, -0.06), stroke: 0.5pt)
      content((x0 + n * d, -0.42), a.at(n+2))
    }

    // 窗口边界（蓝色粗刻度）
    for x in (-W, W) {
      line(
        (x0 + x, 0), (x0 + x, -0.22),
        stroke: (paint: blue, thickness: 1.0pt),
      )
    }
  }

  // 左图：无平移 → 半缝
  draw-grating(0, 0)

  // 右图：平移 d/2 → 完整缝
  draw-grating(gap, d / 2)

  // 图题
  content((0, -0.8), [半缝：$N=2$，缝中心在 $n d$])
  content((gap, -0.8), [完整缝：$N=2$，缝中心在 $(n+1\/2)d$])
})
+ 需要注意的是，一般情况下并不满足$(A B)*C=A(B*C)$，这里只是方便记忆。
+ $k z-omega t$的几种写法$
k z-omega t=(2pi)/(lambda)(z-v t)=2pi f(z- v t)=2pi nu(z/v-t)
$
+ $mu_0=4pi times #quan[1e-7H/m]$，$epsilon_0=1/(4pi times 9 times 10^9)thin #quan[F/m]$。对于$mu approx mu_0$的非磁性介质，光强$
I=(n E^2)/(240 pi)
$
+ $theta_B+theta''_B=pi/2->tan theta''_B=1/tan theta_B=n_1/n_2$，即逆光路仍为布儒斯特光路。
+ 线偏振光的偏振方位角关系$
tan beta'&=E'_s/E'_p=r_s/r_p tan beta=cos(theta-theta'')/cos(theta+theta'')tan beta\
tan beta''&=E''_s/E''_p=t_s/t_p tan beta=cos(theta-theta'')tan beta\
R&=R_s sin^2 beta+R_p cos^2 beta\
T&=T_s sin^2beta+T_p cos^2 beta
$
+ 自然光$alpha=1$，因此$R=(R_s+R_p)/2$，$T=(T_s+T_p)/2$。
+ 全反射时电场的相位跃变$
phi_(r s)&=-2arctan((n_2 Gamma)/(n_1 cos theta))\
phi_(r p)&=pi-2arctan((n_1 Gamma)/(n_2 cos theta))\
phi_(r p)-phi_(r s)&=2 op("arccot")((Gamma cos theta)/(sin theta sin theta''))
$
// + 部分反射时，电场和磁场中总是有且仅有一个跃变，有(无)跃变则界面为波节(腹)。