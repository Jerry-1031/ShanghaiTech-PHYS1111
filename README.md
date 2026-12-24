# ShanghaiTech PHYS1111 Lab Experiment - Mathematica Program
## 用于 PHYS1111 普通物理 实验数据处理的 Mathematica 程序

2026/12/23：更新数据统计函数和一些实验的程序。

# 各项内容

分别对应了普通物理 I 实验的各项数据处理内容。可直接对实验数据进行修改，运行即可获得处理好的数据。

# 数据统计

如下的程序（位于 `数据统计.wls`）可方便对数据进行统计分析与绘图。

```mathematica
DataStatistic[x_List, precision_] := 
  Module[{n, mean, tValue, deltaB, uncertainty}, n = Length[x]; 
   mean = Mean[x]; 
   MeanStandardDeviation[data_] := StandardDeviation[data]/Sqrt[n]; 
   tValue = (InverseCDF[StudentTDistribution[n - 1], p] /. p -> 0.975)/
     Sqrt[n]; DeltaA[data_, t_] := t StandardDeviation[data]; 
   Uncertainty[data_, t_, deltaB_] := 
    Sqrt[DeltaA[data, t]^2 + deltaB^2]; deltaB = 0.95 precision; 
   uncertainty = Uncertainty[x, tValue, deltaB]; Print["Mean: ", mean];
    Print["Standard Deviation: ", StandardDeviation[x]]; 
   Print["Mean Standard Deviation: ", MeanStandardDeviation[x]]; 
   Print["tValue: ", tValue]; Print["deltaA: ", DeltaA[x, tValue]]; 
   Print["deltaB: ", deltaB]; Print["Uncertainty: ", uncertainty]; 
   Return[Around[mean, uncertainty]]];
DataStatistic1[x_List] := DataStatistic[x, 0.1];
DataStatistic2[x_List] := DataStatistic[x, 0.01];
DataStatistic3[x_List] := DataStatistic[x, 0.001];
DataStatistic4[x_List] := DataStatistic[x, 0.0001];
ShowFitPlot[dataX_List, dataY_List, xName_, yName_, plotName_] := 
  Module[{data, fitModel}, data = Transpose[{dataX, dataY}]; 
   fitModel = LinearModelFit[data, x, x]; 
   Print["Best Fit Equation: ", fitModel["BestFit"]]; 
   Print[Show[
     ListPlot[data, PlotStyle -> Red, PlotLabel -> plotName, 
      AxesLabel -> {xName, yName}], 
     Plot[fitModel[x], {x, Min[dataX], Max[dataX]}]]]; 
   Return[fitModel["BestFitParameters"]]];
ShowFitPlot[dataX_List, dataY_List, xName_, yName_] := 
  ShowFitPlot[dataX, dataY, xName, yName, ""];
ShowFitPlot[dataX_List, dataY_List] := 
  ShowFitPlot[dataX, dataY, "", "", ""];
```

## 使用方法

将上面的程序代码粘贴进 Mathematica 中，即定义好了：
- `DataStatistic` 数据统计函数
  - `DataStatistic1` 到 `DataStatistic4` 为实验中保留若干位小数的数据统计函数
- `ShowFitPlot` 线性拟合绘图函数

两个函数为一体机，传参方便、输出直观。

## `DataStatistic`

参数为一个列表和精度，代表要统计的数据和仪器的精度。根据输入列表的长度，使用t分布自动计算 $t$ 值 `tValue` 和 $\Delta A$。

能对最小分度下一位进行估算的，取最小分度值的一半作为仪器误差；不能对最小分度下一位进行估算的仪器，取最小分度作为仪器误差。

常见仪器的精度：
- 电子天平：分度值为 0.1g，使用 `DataStatistic1` 即可
- 普通尺或米尺：分度值为 1mm 即 0.1cm，估读小数点后一位，使用 mm 作为单位处理时使用 `DataStatistic[x_List, 0.5]`，使用 cm 作为单位处理时使用 `DataStatistic[x_List, 0.05]`
- 游标卡尺：常见分度值为 0.02mm 即 0.002cm，不估读，使用 mm 作为单位处理时使用 `DataStatistic[x_List, 0.02]`，使用 cm 作为单位处理时使用 `DataStatistic[x_List, 0.002]`
- 螺旋测微器：分度值为 0.01mm 即 0.001cm，估读小数点后一位，使用 mm 作为单位处理时使用 `DataStatistic[x_List, 0.005]`，使用 cm 作为单位处理时使用 `DataStatistic[x_List, 0.0005]`

输出平均值，标准差，平均标准差, $\Delta A$, $\Delta B$, 不确定度 $U$；返回作为一个 `Around` 对象的平均值与不确定度。

不保证给出的各个 Notebook 中的 $\Delta B$ 正确性，但可以保证上述内容的正确性，使用时请根据测量仪器的类型自行调整。

### 使用例

```mathematica
DataStatistic1[{10.0, 9.9, 10.0, 10.2, 10.1}]

Mean: 10.04
Standard Deviation: 0.114018
Mean Standard Deviation: 0.0509902
tValue: 1.24166
deltaA: 0.141571
deltaB: 0.095
Uncertainty: 0.170492

Around[10.04, 0.1704918863103447]
```

## `ShowFitPlot`

参数为两个列表与对应的轴名称，图名称，其中轴名称与图名称可选。

输出最佳拟合线性函数与拟合图；返回一个有两个参数的列表，分别对应截距与斜率。

### 使用例

```mathematica
ShowFitPlot[{1.0, 3.1, 5.1, 6.9, 9.0}, Table[i, {i, 1, 5}], "Anon Value (a)", "Soyo Value (s)", "Anon-Soyo Fit Plot"]
```

<img src="https://github.com/user-attachments/assets/eb12003c-8cbf-4275-b218-0bd8eee0f043" />

# Note

参考了项目 [Rankyer/ShanghaiTech-PHYS1111](https://github.com/Rankyer/ShanghaiTech-PHYS1111)，在此表示诚挚感谢。

实验记录表，实验讲义等资源见 [Sharp-shi/ShanghaiTech-PHYS1111-wqy](https://github.com/Sharp-shi/ShanghaiTech-PHYS1111-wqy)。

还有不了解 Mathematica 的人？欢迎点击笔者的 Mathematica 入门教程 [Mathematica中的高等数学和线性代数](https://github.com/Jerry-1031/Linear-Algebra-in-Mathematica)！
