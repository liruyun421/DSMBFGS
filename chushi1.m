function S1=chushi1(d)
global m
global n
if d==1 %(-3,3)
    m=2;
    S1 = load('DGO2.mat');
    n=1;
elseif d==2  %(0,1)
    m=2;
    S1 = load('JOS1.mat');%检查
    n=20;
elseif d==3
    m=2;
    S1 = load('JOS1.mat');
    n=100;
elseif d==4 %(-10,10)
    m=2;
    S1 = load('MLF2.mat');
    n=2;
elseif d==5  %(-2,2)
    m=2;
    S1 = load('TE2.mat');
    n=2;
elseif d==6 %(-10,10)  n可以变动
    m=2;
    S1 = load('TE4.mat');
    n=4;
elseif d==7  %(0,10)  n可以变动
    m=3;
    S1 = load('T8.mat');
    n=20;
elseif d==8 %(0,10)
    m=3;
    S1 = load('T8.mat');
    n=10;
    %     n=100;
elseif d==9  %(-100,100)
    m=2;
    S1 = load('SP1.mat');
    n=2;
elseif d==10  %(-100,100)
    m=2;
    S1 = load('SSFYY2.mat');
    n=1;
elseif d==11  %(-10,10)
    m=2;
    S1 = load('SK2.mat');
    n=4;
elseif d==12 %(-3,3)
    m=2;
    S1 = load('VU1.mat');
    n=2;
elseif d==13  %(-PI,PI)
    m=2;
    S1 = load('MOP3.mat');
    n=2;
elseif d==14  %(-30.30)
    m=3;
    S1 = load('MOP5.mat');
    n=2;
elseif d==15   %(-400,400)
    m=3;
    S1 = load('MOP7.mat');
    n=2;
elseif d==16  %(-20,20)
    m=2;
    S1 = load('DD1.mat');
    n=5;
elseif d==17  %(-2,5)
    m=2;
    S1 = load('Toi4.mat');
    n=4;
elseif d==18 % Toi9  TRIDIA
    m=50;
    n=50;
    S1 = load('Toi9.mat');
elseif d==19 % Toi9  TRIDIA
    m=100;
    n=100;
    S1 = load('Toi9.mat');
elseif d==20 %(-2,2)
    m=2;
    S1 = load('PNR.mat');
    n=2;
elseif d==21  %(-100,100)
    m=3;
    S1 = load('AP1.mat');
    n=2;
elseif d==22  %(-100,100)
    m=2;
    S1 = load('AP2.mat');
    n=1;
elseif d==23  %x1 0.1-0.425   x2-x6  -0.16-0.16
    m=2;
    S1 = load('Lov6.mat');
    n=6;
elseif d==24  %(1,3)
    m=2;
    S1 = load('SD.mat');
    n=4;
elseif d==25  %(-50,50)
    m=3;
    S1 = load('IKK1.mat');
    n=2;
elseif d==26  %(-2,2)
    m=3;
    S1 = load('FDS1.mat');
    n=20;
elseif d==27
    m=3;
    S1 = load('FDS1.mat');
    n=40;
elseif d==28
    m=3;
    S1 = load('FDS1.mat');
    n=60;
elseif d==29  %(-100,100)
    m=3;
    S1 = load('MGH4.mat');
    n=2;
elseif d==30  %(-100,100)
    m=3;
    S1 = load('SLCDT2.mat');
    n=10;
elseif d==31  %(-1,1)
    m=4;
    n=4;
    S1 = load('MGH13.mat');
elseif d==32 %FON [-4,4] n=3 m=2 非凸
    S1=load('FON.mat');
    m=2;n=3;
elseif d==33  %(-1,1)
    m=60;
    n=60;
    S1 = load('MGH27.mat');
elseif d==34  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=2;
    n=2;
    S1 = load('Toi9.mat');
elseif d==35   %(-2,2) m=n-1 可以变动
    m=2;
    n=3;
    S1 = load('Toi10.mat');
elseif d==36   %(-2,2) m=n-1 可以变动
    m=5;
    n=6;
    S1 = load('Toi10.mat');
elseif d==37 %QPa m=2,n=10 (-10,10) kappa1=kappa2=10
    S1=load('QPa');
    m=2;
    n=2;
elseif d==38 %QPf m=2,n=500 (-500,500) kappa1=kappa2=10^4
    S1=load('QPe');
    m=2;
    n=6;
elseif d==39 %QPh m=2,n=1000 (-1000,1000) kappa1=kappa2=10^5
    S1=load('QPg');
    m=2;
    n=10;
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% bian wei du
elseif d==40  %(-1,1)
    m=2;
    n=4;
    S1 = load('MGH16.mat');
elseif d==41  %(-1,1)
    m=3;
    n=4;
    S1 = load('MGH16.mat');
elseif d==42  %(-1,1)
    m=3;
    n=3;
    S1 = load('MGH261.mat');
elseif d==43  %(-1,1)
    m=4;
    n=4;
    S1 = load('MGH261.mat');
elseif d==44  %(-1,1)
    m=5;
    n=4;
    S1 = load('MGH16.mat');
elseif d==45  %(-1,1)
    m=12;
    n=4;
    S1 = load('MGH16.mat');
elseif d==46  %(-1,1)
    m=35;
    n=4;
    S1 = load('MGH16.mat');
elseif d==47  %(-1,1)
    m=6;
    n=6;
    S1 = load('MGH261.mat');
elseif d==48  %(-1,1)
    m=15;
    n=15;
    S1 = load('MGH261.mat');
elseif d==49   %(-2,2) m=n-1 可以变动
    m=6;
    n=7;
    S1 = load('Toi10.mat');
elseif d==50   %(-2,2) m=n-1 可以变动
    m=7;
    n=8;
    S1 = load('Toi10.mat');
elseif d==51   %(-2,2) m=n-1 可以变动
    m=15;
    n=16;
    S1 = load('Toi10.mat');
elseif d==52   %(-2,2) m=n-1 可以变动
    m=20;
    n=21;
    S1 = load('Toi10.mat');
elseif d==53  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=8;
    n=8;
    S1 = load('Toi9.mat');
elseif d==54  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=10;
    n=10;
    S1 = load('Toi9.mat');
elseif d==55  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=30;
    n=30;
    S1 = load('Toi9.mat');
elseif d==56  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=40;
    n=40;
    S1 = load('Toi9.mat');
end
end