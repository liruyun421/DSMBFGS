function g=g(x,d)
global m
global n
if d==1%% DGO2鍑芥暟绗竴涓?-9-9
    g1=2*x;
    g2=x/sqrt(81-x^2);
    g=[g1;g2];

elseif d==2%%  JOS1鍑芥暟   6
    a=x(1:n);
    g1=(2/n)*a;
    a=x(1:n);
    g2=(2/n)*(a-2);
    g=[g1';g2'];

elseif d==3%%  JOS1鍑芥暟   6
    a=x(1:n);
    g1=(2/n)*a;
    a=x(1:n);
    g2=(2/n)*(a-2);
    g=[g1';g2'];

elseif d==4%%  MLF2鍑芥暟   9
    g11=(2*x(1)*(x(1)^2+x(2)-11)+(x(1)+x(2)^2-7))/100;
    g12=((x(1)^2+x(2)-11)+2*x(2)*(x(1)+x(2)^2-7))/100;
    g1=[g11 g12];
    g21=(4*x(1)*(4*x(1)^2+2*x(2)-11)+(2*x(1)+4*x(2)^2-7))/50;
    g22=((4*x(1)^2+2*x(2)-11)+4*x(2)*(2*x(1)+4*x(2)^2-7))/50;
    g2=[g21 g22];
    g=[g1;g2];

elseif d==5%%  T2鍑芥暟    11
    g1=[0 cos(x(2))];
    g2=[2*(x(1)-1/sqrt(2))*exp(-(x(1)-1/sqrt(2))^2-(x(2)-1/sqrt(2))^2) 2*(x(2)-1/sqrt(2))*exp(-(x(1)-1/sqrt(2))^2-(x(2)-1/sqrt(2))^2)];
    g=[g1;g2];

elseif d==6%%  T4鍑芥暟    13
    a=x(1:n-1);
    g11=2*a;
    g1=[g11;0];
    g2=ones(n,1);
    g=[g1';g2'];

elseif d==7 %%  T8鍑芥暟
    a=x(1:n);
    g1=3*a.^2;
    b=x(1:n-1);
    g2=[2*(b-4);2*x(n)];
    c=x(2:n);
    g3=[-1/x(1);10*c];
    g=[g1';g2';g3'];

elseif d==8 %%  T8鍑芥暟
    a=x(1:n);
    g1=3*a.^2;
    b=x(1:n-1);
    g2=[2*(b-4);2*x(n)];
    c=x(2:n);
    g3=[-1/x(1);10*c];
    g=[g1';g2';g3'];
    
elseif d==9%%  SP1鍑芥暟    17
    g12=-2*(x(1)-x(2));
    g11=2*(x(1)-1)+2*(x(1)-x(2));
    g1=[g11 g12];
    g21=2*(x(1)-x(2));
    g22=2*(x(2)-3)-2*(x(1)-x(2));
    g2=[g21 g22];
    g=[g1;g2];

elseif d==10%%  SSFYY2鍑芥暟     19
    g1=2*x+5*pi*sin(pi*x/2);
    g2=2*(x-4);
    g=[g1';g2'];

elseif d==11%% SK2
    g1=[2*(x(1)-2) 2*(x(2)+3) 2*(x(3)-5) 2*(x(4)-4)];
    b=x(1)^2+x(2)^2+x(3)^2+x(4)^2;
    c=sin(x(1))+sin(x(2))+sin(x(3))+sin(x(4));
    g21=-((cos(x(1))*(1+b/100)-c*x(1)/50)/(1+b/100)^2);
    g22=-((cos(x(2))*(1+b/100)-c*x(2)/50)/(1+b/100)^2);
    g23=-((cos(x(3))*(1+b/100)-c*x(3)/50)/(1+b/100)^2);
    g24=-((cos(x(4))*(1+b/100)-c*x(4)/50)/(1+b/100)^2);
    g2=[g21 g22 g23 g24];
    g=[g1;g2];
    
elseif d==12%%  VU1鍑芥暟   21
    g11=(-2*x(1))/(x(1)^2+x(2)^2+1)^2;
    g12=(-2*x(2))/(x(1)^2+x(2)^2+1)^2;
    g1=[g11 g12];
    g21=2*x(1);
    g22=6*x(2);
    g2=[g21 g22];
    g=[g1;g2];

elseif d==13%%  MOP3鍑芥暟    25
    A1=0.5*sin(1)-2*cos(1)+sin(2)-1.5*cos(2);
    A2=1.5*sin(1)-cos(1)+2*sin(2)-0.5*cos(2);
    B1=0.5*sin(x(1))-2*cos(x(1))+sin(x(2))-1.5*cos(x(2));
    B2=1.5*sin(x(1))-cos(x(1))+2*sin(x(2))-0.5*cos(x(2));
    g11=2*(A1-B1)*(-0.5*cos(x(1))-2*sin(x(1)))+2*(A2-B2)*(-1.5*cos(x(1))-sin(x(1)));
    g12=2*(A1-B1)*(-cos(x(2))-1.5*sin(x(2)))+2*(A2-B2)*(-2*cos(x(2))-0.5*sin(x(2)));
    g1=[g11 g12];
    g21=2*(x(1)+3);
    g22=2*(x(2)+1);
    g2=[g21 g22];
    g=[g1;g2];
    
elseif d==14 %%  MOP5鍑芥暟
    g11=x(1)+2*x(1)*cos(x(1)^2+x(2)^2);
    g12=x(2)+2*x(2)*cos(x(1)^2+x(2)^2);
    g1=[g11;g12];
    g21=3*(3*x(1)-2*x(2)+4)/4+2*(x(1)-x(2)+1)/27;
    g22=-(3*x(1)-2*x(2)+4)/2-2*(x(1)-x(2)+1)/27;
    g2=[g21;g22];
    g31=-2*x(1)/(x(1)^2+x(2)^2+1)^2+2.2*x(1)*exp(-x(1)^2-x(2)^2);
    g32=-2*x(2)/(x(1)^2+x(2)^2+1)^2+2.2*x(2)*exp(-x(1)^2-x(2)^2);
    g3=[g31;g32];
    g=[g1';g2';g3'];

elseif d==15 %%  MOP7鍑芥暟
    g11=x(1)-2;g12=2*(x(2)+1)/13;
    g1=[g11;g12];
    g21=(x(1)+x(2)-3)/18-(-x(1)+x(2)+2)/4;
    g22=(x(1)+x(2)-3)/18+(-x(1)+x(2)+2)/4;
    g2=[g21;g22];
    g31=2*(x(1)+2*x(2)-1)/175-2*(-x(1)+2*x(2))/17;
    g32=4*(x(1)+2*x(2)-1)/175+4*(-x(1)+2*x(2))/17;
    g3=[g31;g32];
    g=[g1';g2';g3'];
    
elseif d==16%%  DD1鍑芥暟     27
    g1=[2*x(1);2*x(2);2*x(3);2*x(4);2*x(5)];
    g2=[3;2;-1/3;0.03*(x(4)-x(5))^2;-0.03*(x(4)-x(5))^2];
    g=[g1';g2'];

elseif d==17%%  TOI4鍑芥暟   32
    g1=[2*x(1);2*x(2);0;0];
    g2=[x(1)-x(2);-(x(1)-x(2));x(3)-x(4);-(x(3)-x(4))];
    g=[g1';g2'];

elseif d==18  %6 TRIDIA
    g=zeros(m,n);
    g(1,1)=4*(2*x(1)-1);
    g(1,2)=2*x(2);
    for i=2:m-1
        g(i,i-1)=2*i*(2*x(i-1)-x(i))*2-2*(i-1)*x(i-1);
        g(i,i)=2*i*(2*x(i-1)-x(i))*(-1)+2*i*x(i);
    end
    g(m,m-1)=2*m*(2*x(m-1)-x(m))*2-2*(m-1)*x(m-1);
    g(m,m)=2*m*(2*x(m-1)-x(m))*(-1);
    
elseif d==19  %6 TRIDIA
    g=zeros(m,n);
    g(1,1)=4*(2*x(1)-1);
    g(1,2)=2*x(2);
    for i=2:m-1
        g(i,i-1)=2*i*(2*x(i-1)-x(i))*2-2*(i-1)*x(i-1);
        g(i,i)=2*i*(2*x(i-1)-x(i))*(-1)+2*i*x(i);
    end
    g(m,m-1)=2*m*(2*x(m-1)-x(m))*2-2*(m-1)*x(m-1);
    g(m,m)=2*m*(2*x(m-1)-x(m))*(-1);

elseif d==20%%  PNR鍑芥暟    35
    c=10;d=0.25;
    g1=[4*x(1)^3-2*x(1)-c*x(2)+d;4*x(2)^3+2*x(2)-c*x(1)];
    k=1;l=0;
    g2=[2*(x(1)-k);2*(x(2)-l)];
    g=[g1';g2'];

elseif d==21 %ap1
    g1=[(x(1)-1)^3;2*(x(2)-2)^3];
    g2=[exp((x(1)+x(2))/2)*0.5+2*x(1);exp((x(1)+x(2))/2)*0.5+2*x(2)];
    g3=[exp(-x(1))*(-1/6);exp(-x(2))*(-1/3)];
    g=[g1';g2';g3'];
    
elseif d==22%ap2
    g1=2*x;
    g2=2*(x-1);
    g=[g1';g2'];

elseif d==23  %lov6
    g1=[1;0;0;0;0;0];
    g2=[-0.5*1/sqrt(x(1))-sin(10*pi*x(1))-x(1)*cos(10*pi*x(1))*10*pi;2*x(2);2*x(3);2*x(4);2*x(5);2*x(6)];
    g=[g1';g2'];
    
elseif d==24
    g1=[2;sqrt(2);sqrt(2);1];
    g2=[-2/x(1)^2;-2*sqrt(2)/x(2)^2;-2*sqrt(2)/x(3)^2;-2/x(4)^2];
    g=[g1';g2'];

elseif d==25 %IKK1
    g11=2*x(1);g12=0;
    g1=[g11;g12];
    g21=2*(x(1)-20);g22=0;
    g2=[g21;g22];
    g31=0;g32=2*x(2);
    g3=[g31;g32];
    g=[g1';g2';g3'];

elseif d==26 %%  FDS鍑芥暟
    a=x(1:n);
    b=(1:n);
    g1=(4/n^2)*b'.*(a-b').^3;
    F2=0;
    for i=1:n
        f2=x(i)/n;
        F2=f2+F2;
    end
    g2=exp(F2)/n+2*a;
    b=(1:n);
    c=sort(b,'descend');
    g3=-(1/(n*(n+1)))*(b'.*c').*exp(-a);
    g=[g1';g2';g3'];
    
elseif d==27  %%  FDS鍑芥暟
    a=x(1:n);
    b=(1:n);
    g1=(4/n^2)*b'.*(a-b').^3;
    F2=0;
    for i=1:n
        f2=x(i)/n;
        F2=f2+F2;
    end
    g2=exp(F2)/n+2*a;
    b=(1:n);
    c=sort(b,'descend');
    g3=-(1/(n*(n+1)))*(b'.*c').*exp(-a);
    g=[g1';g2';g3'];
    
elseif d==28  %%  FDS鍑芥暟
    a=x(1:n);
    b=(1:n);
    g1=(4/n^2)*b'.*(a-b').^3;
    F2=0;
    for i=1:n
        f2=x(i)/n;
        F2=f2+F2;
    end
    g2=exp(F2)/n+2*a;
    b=(1:n);
    c=sort(b,'descend');
    g3=-(1/(n*(n+1)))*(b'.*c').*exp(-a);
    g=[g1';g2';g3'];
    
elseif d==29
    g1=[1;0];
    g2=[0;1];
    g3=[x(2);x(1)];
    g=[g1';g2';g3'];
    
elseif d==30
    a=x(2:end);
    g1=[4*(x(1)-1)^3;2*(a-1)];
    a=x(3:end);
    g2=[2*(x(1)+1);4*(x(2)+1)^3;2*(a+1)];
    g3=[2*(x(1)-1);2*(x(2)+1);4*(x(3)-1)^3;2*(x(4)+1);2*(x(5)-1);2*(x(6)+1);2*(x(7)-1);2*(x(8)+1);2*(x(9)-1);2*(x(10)+1)];
    g=[g1';g2';g3'];

elseif d==31  %10 mgh13
    g1=[1,10,0,0];
    g2=[0,0,sqrt(5),-sqrt(5)];
    g3=[0,2*(x(2)-2*x(3)),-4*(x(2)-2*x(3)),0];
    g4=[2*sqrt(10)*(x(1)-x(4)),0,0,-2*sqrt(10)*(x(1)-x(4))];
    g=[g1;g2;g3;g4];

elseif d==32 %FON [-4,4] n=3 m=2 非凸
    g1 = 2 * exp(-sum((x - 1/sqrt(3)).^2)) * (x - 1/sqrt(3));
    g2 = 2 * exp(-sum((x + 1/sqrt(3)).^2)) * (x + 1/sqrt(3));
    g=[g1';g2'];

elseif d==33 %12 MGH27
    gg=ones(m-1,n);
    for i=1:m-1
        gg(i,i)=2;
    end
    g1=[];
    for i=1:n
        g11=prod(x)/x(i);
        g1=[g1,g11];
    end
    g=[gg;g1];

elseif d==34  %6 TRIDIA m=n=6 Tio9
    g=zeros(m,n);
    g(1,1)=4*(2*x(1)-1);
    g(1,2)=2*x(2);
    for i=2:m-1
        g(i,i-1)=2*i*(2*x(i-1)-x(i))*2-2*(i-1)*x(i-1);
        g(i,i)=2*i*(2*x(i-1)-x(i))*(-1)+2*i*x(i);
    end
    g(m,m-1)=2*m*(2*x(m-1)-x(m))*2-2*(m-1)*x(m-1);
    g(m,m)=2*m*(2*x(m-1)-x(m))*(-1);   

elseif d==35 %toi10 m=n-1，m=9 n=10
    g=zeros(m,n);
    for i=1:m
        g(i,i)=2*100*(x(i+1)-x(i)^2)*(-2*x(i));
        g(i,i+1)=2*100*(x(i+1)-x(i)^2)+2*(x(i+1)-1);
    end

elseif d==36 %toi10 m=n-1，m=24 n=25
    g=zeros(m,n);
    for i=1:m
        g(i,i)=2*100*(x(i+1)-x(i)^2)*(-2*x(i));
        g(i,i+1)=2*100*(x(i+1)-x(i)^2)+2*(x(i+1)-1);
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
    gradF1 = A1 * x + b1;
    gradF2 = A2 * x + b2;
    g=[gradF1';gradF2'];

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
    gradF1 = A1 * x + b1;
    gradF2 = A2 * x + b2;
    g=[gradF1';gradF2'];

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
    gradF1 = A1 * x + b1;
    gradF2 = A2 * x + b2;
    g=[gradF1';gradF2'];

    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
elseif d==40 %MGH16
    g=[];
    for l=1:m
        g1=2*(x(1)+l/5*x(2)-exp(l/5));
        g2=(2*l/5)*(x(1)+l/5*x(2)-exp(l/5));
        g3=2*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g4=(2*sin(l/5))*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g=[g;g1,g2,g3,g4];
    end
elseif d==41 %MGH16
    g=[];
    for l=1:m
        g1=2*(x(1)+l/5*x(2)-exp(l/5));
        g2=(2*l/5)*(x(1)+l/5*x(2)-exp(l/5));
        g3=2*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g4=(2*sin(l/5))*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g=[g;g1,g2,g3,g4];
    end

elseif d==42    % 2 mgh26
    g=[];
    for i=1:m
        g1=sin(x)';
        g1(i)=sin(x(i))+i*sin(x(i))-cos(x(i));
        g=[g;g1];
    end
elseif d==43   % 2 mgh26
    %     a=0;
    %     for i=1:n
    %         a=a+cos(x(i));
    %     end
    %     g=zeros(m,n);
    %     b=[];
    %     for i=1:n
    %         b=[b,sin(x(i))];
    %     end
    %     for l=1:n
    %         g(l,:)=b*2*(4-a+l*(1-cos(x(l)))-sin(x(l)));
    %     end
    %     for l=1:n
    %         g(i,i)=((i+1)*sin(x(i))-cos(x(i)))*2*(4-a+l*(1-cos(x(l)))-sin(x(l)));
    %     end
    g=[];
    for i=1:m
        g1=sin(x)';
        g1(i)=sin(x(i))+i*sin(x(i))-cos(x(i));
        g=[g;g1];
    end

elseif d==44 %MGH16
    g=[];
    for l=1:m
        g1=2*(x(1)+l/5*x(2)-exp(l/5));
        g2=(2*l/5)*(x(1)+l/5*x(2)-exp(l/5));
        g3=2*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g4=(2*sin(l/5))*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g=[g;g1,g2,g3,g4];
    end

elseif d==45 %MGH16
    g=[];
    for l=1:m
        g1=2*(x(1)+l/5*x(2)-exp(l/5));
        g2=(2*l/5)*(x(1)+l/5*x(2)-exp(l/5));
        g3=2*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g4=(2*sin(l/5))*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g=[g;g1,g2,g3,g4];
    end

elseif d==46 %MGH16
    g=[];
    for l=1:m
        g1=2*(x(1)+l/5*x(2)-exp(l/5));
        g2=(2*l/5)*(x(1)+l/5*x(2)-exp(l/5));
        g3=2*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g4=(2*sin(l/5))*(x(3)+x(4)*sin(l/5)-cos(l/5));
        g=[g;g1,g2,g3,g4];
    end

elseif d==47    % 2 mgh26
    g=[];
    for i=1:m
        g1=sin(x)';
        g1(i)=sin(x(i))+i*sin(x(i))-cos(x(i));
        g=[g;g1];
    end

elseif d==48    % 2 mgh26
    g=[];
    for i=1:m
        g1=sin(x)';
        g1(i)=sin(x(i))+i*sin(x(i))-cos(x(i));
        g=[g;g1];
    end

elseif d==49 %toi10 m=n-1
    g=zeros(m,n);
    for i=1:m
        g(i,i)=2*100*(x(i+1)-x(i)^2)*(-2*x(i));
        g(i,i+1)=2*100*(x(i+1)-x(i)^2)+2*(x(i+1)-1);
    end  
elseif d==50 %toi10 m=n-1
    g=zeros(m,n);
    for i=1:m
        g(i,i)=2*100*(x(i+1)-x(i)^2)*(-2*x(i));
        g(i,i+1)=2*100*(x(i+1)-x(i)^2)+2*(x(i+1)-1);
    end  

elseif d==51 %toi10 m=n-1
    g=zeros(m,n);
    for i=1:m
        g(i,i)=2*100*(x(i+1)-x(i)^2)*(-2*x(i));
        g(i,i+1)=2*100*(x(i+1)-x(i)^2)+2*(x(i+1)-1);
    end  

elseif d==52 %toi10 m=n-1
    g=zeros(m,n);
    for i=1:m
        g(i,i)=2*100*(x(i+1)-x(i)^2)*(-2*x(i));
        g(i,i+1)=2*100*(x(i+1)-x(i)^2)+2*(x(i+1)-1);
    end  

elseif d==53  %6 TRIDIA m=n= Tio9
    g=zeros(m,n);
    g(1,1)=4*(2*x(1)-1);
    g(1,2)=2*x(2);
    for i=2:m-1
        g(i,i-1)=2*i*(2*x(i-1)-x(i))*2-2*(i-1)*x(i-1);
        g(i,i)=2*i*(2*x(i-1)-x(i))*(-1)+2*i*x(i);
    end
    g(m,m-1)=2*m*(2*x(m-1)-x(m))*2-2*(m-1)*x(m-1);
    g(m,m)=2*m*(2*x(m-1)-x(m))*(-1);      
elseif d==54  %6 TRIDIA m=n= Tio9
    g=zeros(m,n);
    g(1,1)=4*(2*x(1)-1);
    g(1,2)=2*x(2);
    for i=2:m-1
        g(i,i-1)=2*i*(2*x(i-1)-x(i))*2-2*(i-1)*x(i-1);
        g(i,i)=2*i*(2*x(i-1)-x(i))*(-1)+2*i*x(i);
    end
    g(m,m-1)=2*m*(2*x(m-1)-x(m))*2-2*(m-1)*x(m-1);
    g(m,m)=2*m*(2*x(m-1)-x(m))*(-1);      

elseif d==55  %6 TRIDIA m=n= Tio9
    g=zeros(m,n);
    g(1,1)=4*(2*x(1)-1);
    g(1,2)=2*x(2);
    for i=2:m-1
        g(i,i-1)=2*i*(2*x(i-1)-x(i))*2-2*(i-1)*x(i-1);
        g(i,i)=2*i*(2*x(i-1)-x(i))*(-1)+2*i*x(i);
    end
    g(m,m-1)=2*m*(2*x(m-1)-x(m))*2-2*(m-1)*x(m-1);
    g(m,m)=2*m*(2*x(m-1)-x(m))*(-1);      

elseif d==56  %6 TRIDIA m=n= Tio9
    g=zeros(m,n);
    g(1,1)=4*(2*x(1)-1);
    g(1,2)=2*x(2);
    for i=2:m-1
        g(i,i-1)=2*i*(2*x(i-1)-x(i))*2-2*(i-1)*x(i-1);
        g(i,i)=2*i*(2*x(i-1)-x(i))*(-1)+2*i*x(i);
    end
    g(m,m-1)=2*m*(2*x(m-1)-x(m))*2-2*(m-1)*x(m-1);
    g(m,m)=2*m*(2*x(m-1)-x(m))*(-1);      
end
end












