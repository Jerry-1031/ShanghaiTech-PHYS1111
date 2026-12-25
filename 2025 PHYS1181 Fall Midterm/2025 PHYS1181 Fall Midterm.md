# 选择题（每题 2 分，可能有一个或多个正确选项）

1. 从窗口扔石块，哪次重力做功最多？（ \textcolor{red}{D} ）  
   A. 斜向上扔出  
   B. 水平扔出  
   C. 斜向下扔出  
   D. 一样多

2. 地球哪处重力最大？（ \textcolor{red}{AB} ）  
   A. 南极  
   B. 北极  
   C. 赤道  
   D. 地心

3. 将弹性系数为 $k$ 的匀质弹簧切成长度相同的两段，新弹簧的弹性系数是（ \textcolor{red}{C} ）  
   A. $k$  
   B. $\frac{k}{2}$  
   C. $2k$  
   D. 都可能

4. 关于机械能，以下说法错误的是（ \textcolor{red}{C} ）  
   A. 势能的零点可以随意选取  
   B. 质点系的总动能等于质心的动能加上各质点相对质心运动的动能  
   C. 一个大小与质点速度有关的有心力是保守力  
   D. 在惯性系中，刚体受到外力的做功等于刚体机械能的增加

5. 质点的运动方程为 $x=2t-7t^3+3$，则该质点作：（ \textcolor{red}{D} ）  
   A. 匀加速直线运动，加速度沿 $x$ 轴正方向  
   B. 变加速直线运动，加速度沿 $x$ 轴负方向  
   C. 匀加速直线运动，加速度沿 $x$ 轴正方向  
   D. 变加速直线运动，加速度沿 $x$ 轴负方向  

6. 在开口大水箱的壁面开一个小孔，孔口中心与水面高度差为 $h$，如图 1 所示。假设水箱的横截面积远大于孔口面积，出流过程中水面的高度变化可以忽略，重力加速度为 $g$，从小孔流出的水初速度 $v$ 等于（ \textcolor{red}{B} ）  
   A. $\sqrt{gh}$  
   B. $\sqrt{2gh}$  
   C. $gh$  
   D. $2gh$

7. 计算匀质圆盘挖去四分之一后的转动惯量。（ \textcolor{red}{A} ）  
   A. $\dfrac{13}{24} MR^2$  
   B. $\dfrac{15}{24} MR^2$  
   C. $MR^2$  
   D. $\dfrac{1}{2} MR^2$  

8. 作匀速圆周运动的质点，对于圆周上某一定点，它的角动量是否守恒？对于通过圆心而与圆面垂直的轴上任一点（非圆心），它的角动量是否守恒？（ \textcolor{red}{C} ）  
   A. 是，是  
   B. 是，否  
   C. 否，否  
   D. 否，是

9. 一个人站在有光滑固定转轴的转动平台上，双臂伸直水平地举起两个哑铃。在该人把两个哑铃水平收缩到自己胸前的过程中，对于人、哑铃与转动平台所组成的系统，下列说法中正确的是（ \textcolor{red}{C} ）  
   A. 机械能守恒、角动量守恒  
   B. 机械能守恒、角动量不守恒  
   C. 机械能不守恒、角动量守恒  
   D. 机械能不守恒、角动量不守恒  

10. 如图所示，质点在 $t=0$ 时刻由原点出发作斜抛运动，其速度为 $\vec{v}=v_x\hat{i}+v_y\hat{j}$，下落回到 $x$ 轴的时刻为 $t$，则下列等式中正确的是（ \textcolor{red}{C} ）  
   A. $\displaystyle\int_{0}^{t}\left|\vec{v}\right|\,dt=\int_{0}^{t}v_x\,dt$  
   B. $\displaystyle\left|\int_{0}^{t}\vec{v}\,dt\right|=\int_{0}^{t}v_y\,dt$  
   C. $\displaystyle\int_{0}^{t}\left|\vec{v}\right|\,dt=\int_{0}^{t}v_x\,dt$  
   D. $\displaystyle\left|\int_{0}^{t}\vec{v}\,dt\right|=\int_{0}^{t}v_y\,dt$

# 计算与证明题

2.（5分）一匀质圆球半径为 $r$，质量为 $m$，从静止开始沿一粗糙斜面纯滚动而下，斜面倾角为 $\theta$，球从上端滚到下端球心高度相差为 $h$，计算小球滚到下端时质心的速度和转动角速度。（转动惯量 $I = \dfrac{2}{5} m r^2$）

\color{red}
   $$\begin{cases}
   m a_c = mg \sin\theta - f \\
   N = mg \cos\theta \\
   f r = I \beta, \quad I = \dfrac{2}{5} m r^2 \\
   \beta \times r = a_c
   \end{cases}$$

   解得

   $$v = \sqrt{\dfrac{10}{7} g h}$$

   $$\omega = \dfrac{v}{r}$$
\color{black}

3.（5分）质量为 $m$，半径为 $R$ 的均匀圆盘，转轴过圆心并与圆盘垂直，求圆盘绕该转轴的转动惯量。

\color{red}
   面密度
   $$\sigma = \dfrac{m}{\pi R^2}$$

   微元质量
   $$dm = 2\pi r \, dr \cdot \sigma$$

   则转动惯量
   $$I = \int dm \cdot r^2 = \int_0^R 2\pi r \, dr \cdot \dfrac{m}{\pi R^2} \cdot r^2= \dfrac{1}{2} m R^2$$
\color{black}

4.（5分）质量为 $m_1$ 和 $m_2$ 的两个小孩，在光滑水平冰面上用绳彼此拉对方。开始时静止，相距为 $L$。问他们将在何处相遇？

\color{red}
   $m_2$ 位于 $x=0$ 处，$m_1$ 位于 $x=L$ 处，相遇位置即为质心处
   $$\frac{m_1}{m_1+m_2}L$$
\color{black}

5.（10分）桌上有一个质量 $M = 1.50\,\text{kg}$ 的板，板上放一质量 $m = 2.45\,\text{kg}$ 的另一物体。设物体与板、板与桌面之间的摩擦系数均为 $\mu = 0.25$。要将板从物体下面抽出，至少需要多大的水平力？

\color{red}
   对板施加水平力 $F$，需克服：板与桌面间的最大静摩擦力
   $$f_{\text{max}} = \mu (M + m)g$$

   与物体对板的滑动摩擦力
   $$\mu mg$$

   由牛顿第二定律：
   $$F - f_{\text{max}} - \mu mg = M a$$

   为使物体不随板一起运动（即板被抽出），临界条件为 $a > 0$，且 $f_{\text{max}} = \mu mg$
   
   解得
   $$F \geq 2\mu (M + m)g$$
\color{black}

6.（10分）证明平行轴定理。

\color{red}
   平行轴定理：$I_d = I_c + md^2$

   绕质心轴
   $$I_c = \int dm \, \vec{r}^2$$

   绕平行轴
   $$I_d = \int dm \, (\vec{r} + \vec{d})^2$$

   由质心定义
   $$\vec{r}_c = \dfrac{1}{m} \int dm \, \vec{r} = 0$$

   因此
   $$\int dm \, \vec{r} = 0$$

   $$\int dm \, \vec{r} \cdot \vec{d} = 0$$

   得
   $$I_d = \int dm \, \vec{r}^2 + \int dm \, \vec{d}^2 + 2 \int dm \, \vec{r} \cdot \vec{d}= I_c + md^2 + 2 \int dm \, \vec{r} \cdot \vec{d}$$
\color{black}

7.（10分）长 $L$、质量 $m$ 的匀质细杆放在光滑的水平面上，以水平力 $F$ 垂直作用在细杆上，作用点离杆一端距离为 $d$。计算 $F$ 作用瞬间细杆的角加速度。

\color{red}
   以质心为转轴：力臂为 $\left| \dfrac{L}{2} - d \right|$，转动惯量 $I = \dfrac{1}{12} m L^2$

   由转动定律
   $$F \left( \dfrac{L}{2} - d \right) = \dfrac{1}{12} m L^2 \beta$$

   解得角加速度
   $$\beta = \dfrac{12 F \left( \dfrac{L}{2} - d \right)}{m L^2}$$
\color{black}

8.（10分）证明：行星在轨道上运动的总能量为 $E = -\frac{G M m}{r_1 + r_2}$，其中 $M$ 是太阳质量，$m$ 是行星质量，$r_1$ 和 $r_2$ 分别为太阳到行星轨道最近和最远的距离。

9.（10分）如图所示，质量为 $m$ 的小球与劲度系数为 $k$ 的轻弹簧构成弹簧振子系统。开始时，弹簧处于原长，小球静止。现以恒力 $F$ 向右拉小球，设小球与水平面间的动摩擦系数为 $\mu$。求小球向右运动的最大距离。

\color{red}
   $$\int F-\mu mg-kx=\frac{1}{2}mdv^2$$
   $$x=\frac{2(F-\mu mg)}{k}$$
\color{black}

10.（15分）如图，用轻弹簧把质量为 $m$ 的金属盘悬挂起来，静止在平衡位置时弹簧伸长了 $l_1 = 10\,\text{cm}$。现有一个质量与金属盘相同的橡皮泥从高于盘底 $h = 30\,\text{cm}$ 处由静止自由下落到盘上。求：金属盘向下运动的最大距离 $l_2$。

\color{red}
   $$l_2=30\,\text{cm}$$
\color{black}