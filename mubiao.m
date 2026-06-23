function m=mubiao(d)

if d==1 %(-3,3)
    m=2;
elseif d==2  %(0,1)
    m=2;

elseif d==3
    m=2;

elseif d==4 %(-10,10)
    m=2;

elseif d==5  %(-2,2)
    m=2;

elseif d==6 %(-10,10)  n可以变动
    m=2;

elseif d==7  %(0,10)  n可以变动
    m=3;

elseif d==8 %(0,10)
    m=3;

elseif d==9  %(-100,100)
    m=2;

elseif d==10  %(-100,100)
    m=2;

elseif d==11  %(-10,10)
    m=2;

elseif d==12 %(-3,3)
    m=2;

elseif d==13  %(-PI,PI)
    m=2;

elseif d==14  %(-30.30)
    m=3;

elseif d==15   %(-400,400)
    m=3;

elseif d==16  %(-20,20)
    m=2;

elseif d==17  %(-2,5)
    m=2;

elseif d==18 % Toi9  TRIDIA
    m=50;

elseif d==19 % Toi9  TRIDIA
    m=100;

elseif d==20 %(-2,2)
    m=2;

elseif d==21  %(-100,100)
    m=3;

elseif d==22  %(-100,100)
    m=2;

elseif d==23  %x1 0.1-0.425   x2-x6  -0.16-0.16
    m=2;

elseif d==24  %(1,3)
    m=2;

elseif d==25  %(-50,50)
    m=3;

elseif d==26  %(-2,2)
    m=3;

elseif d==27
    m=3;

elseif d==28
    m=3;

elseif d==29  %(-100,100)
    m=3;

elseif d==30  %(-100,100)
    m=3;

elseif d==31  %(-1,1)
    m=4;

elseif d==32 %FON [-4,4] n=3 m=2 非凸
    m=2;
elseif d==33  %(-1,1)
    m=60;

elseif d==34  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=2;

elseif d==35   %(-2,2) m=n-1 可以变动
    m=2;

elseif d==36   %(-2,2) m=n-1 可以变动
    m=5;


elseif d==37 %QPa m=2,n=10 (-10,10) kappa1=kappa2=10

    m=2;

elseif d==38 %QPf m=2,n=500 (-500,500) kappa1=kappa2=10^4

    m=2;

elseif d==39 %QPh m=2,n=1000 (-1000,1000) kappa1=kappa2=10^5

    m=2;

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% bian wei du
elseif d==40  %(-1,1)
    m=2;

elseif d==41  %(-1,1)
    m=3;

elseif d==42  %(-1,1)
    m=3;

elseif d==43  %(-1,1)
    m=4;

elseif d==44  %(-1,1)
    m=5;

elseif d==45  %(-1,1)
    m=12;

elseif d==46  %(-1,1)
    m=35;

elseif d==47  %(-1,1)
    m=6;

elseif d==48  %(-1,1)
    m=15;

elseif d==49   %(-2,2) m=n-1 可以变动
    m=6;

elseif d==50   %(-2,2) m=n-1 可以变动
    m=7;

elseif d==51   %(-2,2) m=n-1 可以变动
    m=15;
 
elseif d==52   %(-2,2) m=n-1 可以变动
    m=20;
    
elseif d==53  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=8;
 
elseif d==54  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=10;
 
elseif d==55  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=30;

elseif d==56  %Toi9 (-1,1)  TRIDIA  m=n 可以变维度
    m=40;

end
end