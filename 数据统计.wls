#!/usr/bin/env wolframscript
(* ::Package:: *)

DataStatistic[x_List,precision_]:=Module[{n,mean,tValue,deltaB,uncertainty},n=Length[x];mean=Mean[x];MeanStandardDeviation[data_]:=StandardDeviation[data]/Sqrt[n];tValue=(InverseCDF[StudentTDistribution[n-1],p]/. p->0.975)/Sqrt[n];DeltaA[data_,t_]:=t StandardDeviation[data];Uncertainty[data_,t_,deltaB_]:=Sqrt[DeltaA[data,t]^2+deltaB^2];deltaB=0.95 precision;uncertainty=Uncertainty[x,tValue,deltaB];Print["Mean: ",mean];Print["Standard Deviation: ",StandardDeviation[x]];Print["Mean Standard Deviation: ",MeanStandardDeviation[x]];Print["tValue: ",tValue];Print["deltaA: ",DeltaA[x,tValue]];Print["deltaB: ",deltaB];Print["Uncertainty: ",uncertainty];Return[Around[mean,uncertainty]]];
DataStatistic1[x_List]:=DataStatistic[x,0.1];
DataStatistic2[x_List]:=DataStatistic[x,0.01];
DataStatistic3[x_List]:=DataStatistic[x,0.001];
DataStatistic4[x_List]:=DataStatistic[x,0.0001];
ShowFitPlot[dataX_List,dataY_List,xName_,yName_,plotName_]:=Module[{data,fitModel},data=Transpose[{dataX,dataY}];fitModel=LinearModelFit[data,x,x];Print["Best Fit Equation: ",fitModel["BestFit"]];Print[Show[ListPlot[data,PlotStyle->Red,PlotLabel->plotName,AxesLabel->{xName,yName}],Plot[fitModel[x],{x,Min[dataX],Max[dataX]}]]];Return[fitModel["BestFitParameters"]]];
ShowFitPlot[dataX_List,dataY_List,xName_,yName_]:=ShowFitPlot[dataX,dataY,xName,yName,""];
ShowFitPlot[dataX_List,dataY_List]:=ShowFitPlot[dataX,dataY,"","",""];
