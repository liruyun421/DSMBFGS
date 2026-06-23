clear,clc
close all
%%
global m
global n
j=1;
j1=1;
alphamax=10^10;
epsilon=2.22e-16;
h=56;
Loop=200;
Rloopk=zeros(Loop,h);
Rloopnf=zeros(Loop,h);
Rloopng=zeros(Loop,h);
Rloopt=zeros(Loop,h);


for d=6
   
    for iLoop=1:300
        %% 鍒濆鐐?
        tic;
        k=1;
        nf=1;
        ng=1;
        S1=chushi1(d);
        BP1 = struct2cell(S1);
        Mymat1 = cell2mat(BP1);
%         xk=Mymat1(1:n,iLoop);
%         xk=rand(2,1)*4-2; %PNR m=2 d=48
%         xk=rand(5,1)*40-20; %DD1 m=2
%         xk=rand(20,1)*4-2; %FDS1*1 m=3
%         xk=rand(2,1)*800-400; %MOP7 m=3 d=36
        xk=rand(2,1)*2-1; %Toi9*3 m=2 d=116
        xk=rand(20,1); %JOS1 m=2 d=6
        R=g(xk,d);
        ng=ng+1;
        r=[];
        for i=1:m
            r1=1/max(1,norm(R(i,1:n),inf));
            r=[r;r1];
        end
        r1=repmat(r,1,n);
        G=R.*r1;
        F0=f(xk,d).*r;
        F=f(xk,d);
        nf=nf+1;
        H=eye(n);
        while 1
            %             xx=ones(n+1,1)+1;
            %             fun = @(x)x(n+1);
            %             nonlcon=@(x)circlecon(x,G,B,m,n);
            %             options = optimoptions('fmincon','Display','iter','Algorithm','sqp');%,'Algorithm','sqp'二次规划算法
            %             [dd,sitak,exitflag,output,lambda] = fmincon(fun,xx,[],[],[],[],[],[],nonlcon,options);
            %             lammda=lambda.ineqnonlin;  %表示非线性不等式  %lambda 获得各种约束的拉格朗日乘子
            %             lammda1=repmat(lammda,1,n);
            %             dNG=dd(1:n);
%                            fun2=@(x)1/2*sum(G.*x)*H*sum(G.*x)';%匿名函数 %DS2
%                            Aeq=ones(1,m);
%                            beq=1;
%                            xx2=zeros(m,1);
%                            options = optimoptions('fmincon','Display','iter','Algorithm','sqp');
%                            [lammda,fval] = fmincon(fun2,xx2,[],[],Aeq,beq,zeros(m,1),[],[],options);
            A1=G*H*G';   %DS1
            A=(A1+A1')/2;
            Aeq=ones(1,m);
            beq=1;
            lb=zeros(m,1);
            xx=ones(m,1);
            [lammda,fval]= quadprog(A,[],[],[],Aeq,beq,lb,[],xx);
            dNG=-H*G'*lammda;
            sitak=-fval;
            %% 停止准则
            if abs(sitak)<=5*sqrt(epsilon)
                break
            end
            %% Compute initial step 
%             if k==1
%                 alphak=1/norm(dNG);
%                 alphak=max(alphak,1);
%                 alphak=min(alphak,alphamax);
%                 fxkdk=max(G*dNG);
%             else
%                 fxk1dk1=max(G*dNG);
%                 alphak=alphak*fxkdk/fxk1dk1;
%                 alphak=max(alphak,0.02);
%                 alphak=min(alphak,100);
%                 fxkdk=fxk1dk1;
%             end
            %% armijo 鎼滅储
           [alphak,nf]=armijo(xk,dNG,sitak,nf,F0,r,m,d);
%             [alphak,nf]=armijo(alphak,xk,dNG,sitak,nf,F0,r,m,d);
            x1=xk+alphak*dNG;
            G1=g(x1,d).*r1;
            ng=ng+1;
            F0=f(x1,d).*r;
            F1=f(x1,d);
            nf=nf+1;
            %% 矩阵H的更新
            sk=x1-xk;
            yk=G1-G;
            uk=sum(yk.*lammda)';
          %   theta1=norm(sk)^2/(uk'*sk);
            theta1=(uk'*sk)/norm(uk)^2;
            if uk'*sk >0
                D=max(theta1-2*theta1*((sk.*uk)/(sk'*uk))+(1+theta1*(norm(uk)^2/(sk'*uk)))*((sk.*sk)/(sk'*uk)),1e-4);
                D1=diag(D);
                H=D1-(sk*uk'*D1+D1*uk*sk')/(sk'*uk)+(1+(uk'*D1*uk)/(sk'*uk))*((sk*sk')/(sk'*uk));
            end
            if  k>=2000
                k=nan;
                nf=nan;
                ng=nan;
                break
            end
            G=G1;
            xk=x1;
            k=k+1;
        end
        t=toc;
        FF1=f(xk,d)';
        Rloopk(iLoop,j)=k;
        Rloopnf(iLoop,j)=nf;
        Rloopng(iLoop,j)=ng;
        Rloopt(iLoop,j)=t;
        Rloopchu(iLoop,j1:j1+m-1)=FF1;
                 plot(F(1,1),F(2,1),'.k',F1(1,1),F1(2,1),'r*','MarkerSize',4);
                 plot([F(1,1),F1(1,1)],[F(2,1),F1(2,1)],'k');
                 %axis([0 1 0 40])
                 xlabel({'$F_1(x)$'},'Interpreter','latex')
                 ylabel({'$F_2(x)$'},'Interpreter','latex')
                 title('JOS1','fontname','Times New Roman','Color','k','FontSize',13)
                 pause(0.1);
                 hold on;
                 
                 %%
%                         plot3([F(1,1),F1(1,1)],[F(2,1),F1(2,1)],[F(3,1),F1(3,1)],'Color','k');
%                         scatter3(F1(1,1), F1(2,1), F1(3,1),'r*')
%                         %axis([0 1 0 40])
%                         xlabel({'$F_1(x)$'},'Interpreter','latex')
%                         ylabel({'$F_2(x)$'},'Interpreter','latex')
%                         zlabel({'$F_3(x)$'},'Interpreter','latex')
%                         title('FDS1*1','fontname','Times New Roman','Color','k','FontSize',13)
%                         pause(0.1);
%                         hold on;
    end
    j=j+1;
    j1=j1+m;
 end

