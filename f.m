function f=f(x,d)
global m
global n
if d==1%% DGO2鍑芥暟绗竴涓?-3-3
    f1=x^2;
    f2=9-sqrt(81-x^2); %定义域 （-9，9）严凸
    f=[f1;f2];
elseif d==2%%  JOS1鍑芥暟0-1
    F1=0;
    for i=1:n
        a=x(i)^2/n;
        F1=F1+a;
    end
    f1=F1;
    F2=0;
    for i=1:n
        b=(x(i)-2)^2/n;
        F2=F2+b;
    end
    f2=F2;
    f=[f1;f2];
elseif d==3%%  JOS1鍑芥暟0-1
    F1=0;
    for i=1:n
        a=x(i)^2/n;
        F1=F1+a;
    end
    f1=F1;
    F2=0;
    for i=1:n
        b=(x(i)-2)^2/n;
        F2=F2+b;
    end
    f2=F2;
    f=[f1;f2];

elseif d==4%%  MLF2鍑芥暟-10-10
    f1=-(5-((x(1)^2+x(2)-11)^2+(x(1)+x(2)^2-7)^2)/200);
    f2=-(5-((4*x(1)^2+2*x(2)-11)^2+(2*x(1)+4*x(2)^2-7)^2)/200);
    f=[f1;f2];

elseif d==5%%  T2鍑芥暟-2-2
    f1=sin(x(2));
    f2=1-exp(-(x(1)-1/sqrt(2))^2-(x(2)-1/sqrt(2))^2);
    f=[f1;f2];

elseif d==6%%  T4鍑芥暟-10-10   10缁?
    F1=0;
    for i=1:n-1
        a=x(i)^2;
        F1=F1+a;
    end
    f1=F1+2;
    F2=0;
    for i=1:n
        b=x(i);
        F2=F2+b;
    end
    f2=F2-2;
    f=[f1;f2];

elseif d==7%%  T8鍑芥暟   6 0-10 3wei
    f1=0;
    for i=1:n
        a=x(i)^3;
        f1=f1+a;
    end
    F2=0;
    for i=1:n-1
        b=(x(i)-4)^2;
        F2=F2+b;
    end
    f2=F2+x(n)^2;
    F3=0;
    for i=2:n
        c=5*x(i)^2;
        F3=F3+c;
    end
    f3=-log(x(1))+F3;
    f=[f1;f2;f3];

elseif d==8%%  T8鍑芥暟   6 0-10 3wei
    f1=0;
    for i=1:n
        a=x(i)^3;
        f1=f1+a;
    end
    F2=0;
    for i=1:n-1
        b=(x(i)-4)^2;
        F2=F2+b;
    end
    f2=F2+x(n)^2;
    F3=0;
    for i=2:n
        c=5*x(i)^2;
        F3=F3+c;
    end
    f3=-log(x(1))+F3;
    f=[f1;f2;f3];
    
elseif d==9%%  SP1鍑芥暟-100-100 严格凸
    f1=(x(1)-1)^2+(x(1)-x(2))^2;
    f2=(x(2)-3)^2+(x(1)-x(2))^2;
    f=[f1;f2];

elseif d==10%% SSFYY2鍑芥暟-100-100
    f1=10+x^2-10*cos(x*pi/2);
    f2=(x-4)^2;
    f=[f1;f2];

elseif d==11%% SK2-10-10
    f1=(x(1)-2)^2+(x(2)+3)^2+(x(3)-5)^2+(x(4)-4)^2-5;
    b=x(1)^2+x(2)^2+x(3)^2+x(4)^2;
    f2=-((sin(x(1))+sin(x(2))+sin(x(3))+sin(x(4)))/(1+b/100));
    f=[f1;f2];
    
elseif d==12 %%  VU1鍑芥暟-3-3
    f1=1/(x(1)^2+x(2)^2+1);
    f2=x(1)^2+3*x(2)^2+1;
    f=[f1;f2];

elseif d==13%%  MOP3鍑芥暟-PI-PI
    A1=0.5*sin(1)-2*cos(1)+sin(2)-1.5*cos(2);
    A2=1.5*sin(1)-cos(1)+2*sin(2)-0.5*cos(2);
    B1=0.5*sin(x(1))-2*cos(x(1))+sin(x(2))-1.5*cos(x(2));
    B2=1.5*sin(x(1))-cos(x(1))+2*sin(x(2))-0.5*cos(x(2));
    f1=-(-1-(A1-B1)^2-(A2-B2)^2);
    f2=-(-(x(1)+3)^2-(x(2)+1)^2);
    f=[f1;f2];
    
elseif d==14%%  MOP5鍑芥暟   7 -30-30  2wei
    f1=0.5*(x(1)^2+x(2)^2)+sin(x(1)^2+x(2)^2); %非全局凸、凹
    f2=(3*x(1)-2*x(2)+4)^2/8+(x(1)-x(2)+1)^2/27+15; %严格凸
    f3=1/(x(1)^2+x(2)^2+1)-1.1*exp(-x(1)^2-x(2)^2);
    f=[f1;f2;f3];

elseif d==15 %%  MOP7鍑芥暟   8 -400-400 2wei
    f1=(x(1)-2)^2/2+(x(2)+1)^2/13+3;
    f2=(x(1)+x(2)-3)^2/36+(-x(1)+x(2)+2)^2/8-17;
    f3=(x(1)+2*x(2)-1)^2/175+(-x(1)+2*x(2))^2/17-13;
    f=[f1;f2;f3];
    
elseif d==16%%  DD1鍑芥暟-20-20
    f1=x(1)^2+x(2)^2+x(3)^2+x(4)^2+x(5)^2;
    f2=3*x(1)+2*x(2)-x(3)/3+0.01*(x(4)-x(5))^3;
    f=[f1;f2];

elseif d==17%%  Toi4鍑芥暟-2-5
    f1=x(1)^2+x(2)^2+1;
    f2=0.5*((x(1)-x(2))^2+(x(3)-x(4))^2)+1;
    f=[f1;f2];

elseif d==18  %TRIDIA -1-1 m=n=100   5     Toi9
    f=[];
    f1=(2*x(1)-1)^2+x(2)^2;
    f=[f;f1];
    for i=2:m-1
        ff=i*(2*x(i-1)-x(i))^2-(i-1)*x(i-1)^2+i*x(i)^2;
        f=[f;ff];
    end
    fm=m*(2*x(m-1)-x(m))^2-(m-1)*x(m-1)^2;
    f=[f;fm];
    
 elseif d==19  %TRIDIA -1-1 m=n=200   5     Toi9
    f=[];
    f1=(2*x(1)-1)^2+x(2)^2;
    f=[f;f1];
    for i=2:m-1
        ff=i*(2*x(i-1)-x(i))^2-(i-1)*x(i-1)^2+i*x(i)^2;
        f=[f;ff];
    end
    fm=m*(2*x(m-1)-x(m))^2-(m-1)*x(m-1)^2;
    f=[f;fm];   

elseif d==20 %%  PNR鍑芥暟-2-2 c d k l文献来源中未给
    c=10;d=0.25;
    f1=x(1)^4+x(2)^4-x(1)^2+x(2)^2-c*x(1)*x(2)+d*x(1)+20;
    k=1;
    l=0;
    f2=(x(1)-k)^2+(x(2)-l)^2;
    f=[f1;f2];

elseif d==21 %ap1 -100-100
    f1=1/4*((x(1)-1)^4+2*(x(2)-4)^4);
    f2=exp((x(1)+x(2))/2)+x(1)^2+x(2)^2;
    f3=1/6*(exp(-x(1))+2*exp(-x(2)));
    f=[f1;f2;f3];

elseif d==22 %ap2 -100-100
    f1=x^2-4;
    f2=(x-1)^2;
    f=[f1;f2];

elseif d==23  %lov6 x1 0.1-0.425   x2-x6  -0.16-0.16
    f1=x(1);
    f2=1-sqrt(x(1))-x(1)*sin(10*pi*x(1))+x(2)^2+x(3)^2+x(4)^2+x(5)^2+x(6)^2;
    f=[f1;f2];
    
elseif d==24  %SD  (1,3)
    f1=2*x(1)+sqrt(2)*x(2)+sqrt(2)*x(3)+x(4);
    f2=2/x(1)+2*sqrt(2)/x(2)+2*sqrt(2)/x(3)+2/x(4);
    f=[f1;f2];

elseif d==25  %% IKK1   1 -50-50 2wei   三个目标
    f1=x(1)^2;
    f2=(x(1)-20)^2;
    f3=x(2)^2;
    f=[f1;f2;f3];
    
elseif d==26%%  FDS   9  -2-2 10,50,100wei
    F1=0;
    for i=1:n
        a=i*(x(i)-i)^4;
        F1=a+F1;
    end
    f1=F1/n^2;
    F2=0;
    for i=1:n
        a=x(i)/n;
        F2=a+F2;
    end
    f2=exp(F2)+norm(x,2)^2;
    F3=0;
    for i=1:n
        a=i*(n-i+1)*exp(-x(i));
        F3=a+F3;
    end
    f3=F3/(n*(n+1));
    f=[f1;f2;f3];
    
elseif d==27%%  FDS  9  -2-2 10,50,100wei
    F1=0;
    for i=1:n
        a=i*(x(i)-i)^4;
        F1=a+F1;
    end
    f1=F1/n^2;
    F2=0;
    for i=1:n
        a=x(i)/n;
        F2=a+F2;
    end
    f2=exp(F2)+norm(x,2)^2;
    F3=0;
    for i=1:n
        a=i*(n-i+1)*exp(-x(i));
        F3=a+F3;
    end
    f3=F3/(n*(n+1));
    f=[f1;f2;f3];
    
elseif d==28  %%  FDS   9  -2-2 10,50,100wei
    F1=0;
    for i=1:n
        a=i*(x(i)-i)^4;
        F1=a+F1;
    end
    f1=F1/n^2;
    F2=0;
    for i=1:n
        a=x(i)/n;
        F2=a+F2;
    end
    f2=exp(F2)+norm(x,2)^2;
    F3=0;
    for i=1:n
        a=i*(n-i+1)*exp(-x(i));
        F3=a+F3;
    end
    f3=F3/(n*(n+1));
    f=[f1;f2;f3];
    
elseif d==29  % MGH4 -100-100
    f1=x(1)-10^6;
    f2=x(2)-2*10^(-6);
    f3=x(1)*x(2)-2;
    f=[f1;f2;f3];
    
elseif d==30  %-100-100 %SLCDT2
    f11=0;
    for i=2:10
        f12=(x(i)-1)^2;
        f11=f12+f11;
    end
    f1=f11+(x(1)-1)^4;
    f12=0;
    for i=3:10
        f13=(x(i)+1)^2;
        f12=f13+f12;
    end
    f2=f12+(x(1)+1)^2+(x(2)+1)^4;
    f3=(x(1)-1)^2+(x(2)+1)^2+(x(3)-1)^4+(x(4)+1)^2+(x(5)-1)^2+(x(6)+1)^2+(x(7)-1)^2+(x(8)+1)^2+(x(9)-1)^2+(x(10)+1)^2;
    f=[f1;f2;f3];

elseif d==31 %mgh13  10  m=n=4  -1-1
    f1=x(1)+10*x(2);
    f2=sqrt(5)*(x(3)-x(4));
    f3=(x(2)-2*x(3))^2;
    f4=sqrt(10)*(x(1)-x(4))^2;
    f=[f1;f2;f3;f4];
    
elseif d==32 %FON [-4,4] n=3 m=2 非凸
    f1 = 1 - exp(-sum((x - 1/sqrt(3)).^2));
    f2 = 1 - exp(-sum((x+ 1/sqrt(3)).^2));
    f=[f1;f2];
    
elseif d==33 % MGH27 -1-1 %m=10,n=10   12 mgh271(50,100),mgh272
    ff=[];
    for i=1:m-1
        f1=x(i)+sum(x)-(n+1);
        ff=[ff;f1];
    end
    f2=prod(x)-1;
    f=[ff;f2];
    
elseif d==34  %TRIDIA -1-1 m=n=6   5     Toi9
    f=[];
    f1=(2*x(1)-1)^2+x(2)^2;
    f=[f;f1];
    for i=2:m-1
        ff=i*(2*x(i-1)-x(i))^2-(i-1)*x(i-1)^2+i*x(i)^2;
        f=[f;ff];
    end
    fm=m*(2*x(m-1)-x(m))^2-(m-1)*x(m-1)^2;
    f=[f;fm];
    
elseif d==35 %-2-2 Rosenbrock   9 toi10 m=n-1，m=9 n=10
    f=[];
    for i=1:m
        fi=100*(x(i+1)-x(i)^2)^2+(x(i+1)-1)^2;
        f=[f;fi];
    end    

elseif d==36 %-2-2 Rosenbrock   9 toi10 m=n-1，m=24 n=25
    f=[];
    for i=1:m
        fi=100*(x(i+1)-x(i)^2)^2+(x(i+1)-1)^2;
        f=[f;fi];
    end        
    
elseif d==37 %QPa m=2,n=10 (-10,10) kappa1=kappa2=10
    rng(0); % 固定种子（保证结果可重复）
    %  构造病态矩阵A1 (条件数kappa1)
    [H1, ~] = qr(randn(n));          % 随机正交矩阵（QR分解生成）
    kappa1=10;                       
    d1 = logspace(0, log10(kappa1), n); % 对数间距特征值（更符合病态矩阵特征）
    D1 = diag(d1);                   % 对角矩阵（条件数=max(d1)/min(d1)=kappa1）
    A1 = H1 * D1 * H1';              % 正交相似变换（保持特征值/条件数）
    b1 = randn(n, 1);                % 随机线性项（标准正态分布）
    %  构造病态矩阵A2 (条件数kappa2)
    [H2, ~] = qr(randn(n));
    kappa2=10;
    d2 = logspace(0, log10(kappa2), n);
    D2 = diag(d2);
    A2 = H2 * D2 * H2';
    b2 = randn(n, 1);
    F1 = 0.5 * x' * A1 * x + b1' * x; F1 = F1(1); % 转为标量
    F2 = 0.5 * x' * A2 * x + b2' * x; F2 = F2(1);
    f=[F1;F2];
    
elseif d==38 %QPf m=2,n=500 (-500,500) kappa1=kappa2=10^4
    rng(0); % 固定种子（保证结果可重复）
    %  构造病态矩阵A1 (条件数kappa1)
    [H1, ~] = qr(randn(n));          % 随机正交矩阵（QR分解生成）
    kappa1=10^4;                       
    d1 = logspace(0, log10(kappa1), n); % 对数间距特征值（更符合病态矩阵特征）
    D1 = diag(d1);                   % 对角矩阵（条件数=max(d1)/min(d1)=kappa1）
    A1 = H1 * D1 * H1';              % 正交相似变换（保持特征值/条件数）
    b1 = randn(n, 1);                % 随机线性项（标准正态分布）
    %  构造病态矩阵A2 (条件数kappa2)
    [H2, ~] = qr(randn(n));
    kappa2=10^4;
    d2 = logspace(0, log10(kappa2), n);
    D2 = diag(d2);
    A2 = H2 * D2 * H2';
    b2 = randn(n, 1);
    F1 = 0.5 * x' * A1 * x + b1' * x; F1 = F1(1); % 转为标量
    F2 = 0.5 * x' * A2 * x + b2' * x; F2 = F2(1);
    f=[F1;F2];
    
elseif d==39 %QPh m=2,n=1000 (-1000,1000) kappa1=kappa2=10^5
    rng(0); % 固定种子（保证结果可重复）
    %  构造病态矩阵A1 (条件数kappa1)
    [H1, ~] = qr(randn(n));          % 随机正交矩阵（QR分解生成）
    kappa1=10^5;                       
    d1 = logspace(0, log10(kappa1), n); % 对数间距特征值（更符合病态矩阵特征）
    D1 = diag(d1);                   % 对角矩阵（条件数=max(d1)/min(d1)=kappa1）
    A1 = H1 * D1 * H1';              % 正交相似变换（保持特征值/条件数）
    b1 = randn(n, 1);                % 随机线性项（标准正态分布）
    %  构造病态矩阵A2 (条件数kappa2)
    [H2, ~] = qr(randn(n));
    kappa2=10^5;
    d2 = logspace(0, log10(kappa2), n);
    D2 = diag(d2);
    A2 = H2 * D2 * H2';
    b2 = randn(n, 1);
    F1 = 0.5 * x' * A1 * x + b1' * x; F1 = F1(1); % 转为标量
    F2 = 0.5 * x' * A2 * x + b2' * x; F2 = F2(1);
    f=[F1;F2];
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
elseif d==40  %MGH16  [-1,1]
    f=[];
    for l=1:m
        f1=(x(1)+l/5*x(2)-exp(l/5))^2+(x(3)+x(4)*sin(l/5)-cos(l/5))^2;
        f=[f;f1];
    end      
elseif d==41  %MGH16  [-1,1]
    f=[];
    for l=1:m
        f1=(x(1)+l/5*x(2)-exp(l/5))^2+(x(3)+x(4)*sin(l/5)-cos(l/5))^2;
        f=[f;f1];
    end    
    
elseif d==42 %m=n=6 x0  -1-1   %mgh26   
    f=[];
    a=0;
    for i=1:n
        a=a+cos(x(i));
    end
    for l=1:n
        f1=n-a+l*(1-cos(x(l)))-sin(x(l));
        f=[f;f1];
    end
    
elseif d==43 %m=n=6 x0  -1-1   %mgh26
    f=[];
    a=0;
    for i=1:n
        a=a+cos(x(i));
    end
    for l=1:n
        f1=n-a+l*(1-cos(x(l)))-sin(x(l));
        f=[f;f1];
    end
    
elseif d==44  %MGH16  [-1,1]
    f=[];
    for l=1:m
        f1=(x(1)+l/5*x(2)-exp(l/5))^2+(x(3)+x(4)*sin(l/5)-cos(l/5))^2;
        f=[f;f1];
    end    
    
elseif d==45  %MGH16  [-1,1]
    f=[];
    for l=1:m
        f1=(x(1)+l/5*x(2)-exp(l/5))^2+(x(3)+x(4)*sin(l/5)-cos(l/5))^2;
        f=[f;f1];
    end    
    
elseif d==46  %MGH16  [-1,1]
    f=[];
    for l=1:m
        f1=(x(1)+l/5*x(2)-exp(l/5))^2+(x(3)+x(4)*sin(l/5)-cos(l/5))^2;
        f=[f;f1];
    end  
    
elseif d==47 %m=n=6 x0  -1-1   %mgh26
    f=[];
    a=0;
    for i=1:n
        a=a+cos(x(i));
    end
    for l=1:n
        f1=n-a+l*(1-cos(x(l)))-sin(x(l));
        f=[f;f1];
    end
    
elseif d==48 %m=n=6 x0  -1-1   %mgh26
    f=[];
    a=0;
    for i=1:n
        a=a+cos(x(i));
    end
    for l=1:n
        f1=n-a+l*(1-cos(x(l)))-sin(x(l));
        f=[f;f1];
    end    
    
elseif d==49 %-2-2 Rosenbrock   9 toi10 m=n-1
    f=[];
    for i=1:m
        fi=100*(x(i+1)-x(i)^2)^2+(x(i+1)-1)^2;
        f=[f;fi];
    end
elseif d==50 %-2-2 Rosenbrock   9 toi10 m=n-1
    f=[];
    for i=1:m
        fi=100*(x(i+1)-x(i)^2)^2+(x(i+1)-1)^2;
        f=[f;fi];
    end
    
elseif d==51 %-2-2 Rosenbrock   9 toi10 m=n-1
    f=[];
    for i=1:m
        fi=100*(x(i+1)-x(i)^2)^2+(x(i+1)-1)^2;
        f=[f;fi];
    end
    
elseif d==52 %-2-2 Rosenbrock   9 toi10 m=n-1
    f=[];
    for i=1:m
        fi=100*(x(i+1)-x(i)^2)^2+(x(i+1)-1)^2;
        f=[f;fi];
    end

elseif d==53  %TRIDIA -1-1      Toi9
    f=[];
    f1=(2*x(1)-1)^2+x(2)^2;
    f=[f;f1];
    for i=2:m-1
        ff=i*(2*x(i-1)-x(i))^2-(i-1)*x(i-1)^2+i*x(i)^2;
        f=[f;ff];
    end
    fm=m*(2*x(m-1)-x(m))^2-(m-1)*x(m-1)^2;
    f=[f;fm];
elseif d==54  %TRIDIA -1-1      Toi9
    f=[];
    f1=(2*x(1)-1)^2+x(2)^2;
    f=[f;f1];
    for i=2:m-1
        ff=i*(2*x(i-1)-x(i))^2-(i-1)*x(i-1)^2+i*x(i)^2;
        f=[f;ff];
    end
    fm=m*(2*x(m-1)-x(m))^2-(m-1)*x(m-1)^2;
    f=[f;fm];
    
elseif d==55  %TRIDIA -1-1      Toi9
    f=[];
    f1=(2*x(1)-1)^2+x(2)^2;
    f=[f;f1];
    for i=2:m-1
        ff=i*(2*x(i-1)-x(i))^2-(i-1)*x(i-1)^2+i*x(i)^2;
        f=[f;ff];
    end
    fm=m*(2*x(m-1)-x(m))^2-(m-1)*x(m-1)^2;
    f=[f;fm];
    
elseif d==56  %TRIDIA -1-1      Toi9
    f=[];
    f1=(2*x(1)-1)^2+x(2)^2;
    f=[f;f1];
    for i=2:m-1
        ff=i*(2*x(i-1)-x(i))^2-(i-1)*x(i-1)^2+i*x(i)^2;
        f=[f;ff];
    end
    fm=m*(2*x(m-1)-x(m))^2-(m-1)*x(m-1)^2;
    f=[f;fm];    
end
end

