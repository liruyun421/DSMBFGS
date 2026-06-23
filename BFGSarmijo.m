clear,clc
%% 直接运行
global m
global n
j=1;
j1=1;
%yita=0.85;
alphamax=10^10;
epsilon=2.22e-16;
h=56;
Loop=200;
Rloopk=zeros(Loop,h);
Rloopnf=zeros(Loop,h);
Rloopng=zeros(Loop,h);
Rloopt=zeros(Loop,h);
for d=1:56
    
    for iLoop=1:Loop
        %% 初始化
        tic;
        k=1;
        nf=1;
        ng=1;
        S1=chushi1(d);
        BP1 = struct2cell(S1);
        Mymat1 = cell2mat(BP1);
        xk=Mymat1(1:n,iLoop);
        R=g(xk,d);
        ng=ng+1;
        r=[];
        for i=1:m
            r1=1/max(1,norm(R(i,1:n),inf));
            r=[r;r1];
        end
        r1=repmat(r,1,n);
        G=R.*r1;
        F=f(xk,d).*r;
        nf=nf+1;
        B=repmat(eye(n),m,1);
        while 1
                        xx=ones(n+1,1)+1;
                        fun = @(x)x(n+1);
                        nonlcon=@(x)circlecon(x,G,B,m,n);
                        options = optimoptions('fmincon','Display','iter','Algorithm','sqp');%,'Algorithm','sqp'二次规划算法
                        [dd,sitak,exitflag,output,lambda] = fmincon(fun,xx,[],[],[],[],[],[],nonlcon,options);
                        lammda=lambda.ineqnonlin;  %表示非线性不等式  %lambda 获得各种约束的拉格朗日乘子
                        dNG=dd(1:n);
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
            alphak=1;
%             alphamax=10^10;
%             [alphak,nf,ng]=qwolfe(xk,dNG,alphak,alphamax,nf,ng,r,r1,m,n,d);
            [alphak,nf]=armijo(xk,dNG,sitak,nf,F,r,m,d);
            x1=xk+alphak*dNG;
            G1=g(x1,d).*r1;
            ng=ng+1;
            F=f(x1,d).*r;
            nf=nf+1;             
            %% 矩阵B的更新
            sk=x1-xk;
            Bk=zeros(m*n,n);
            a=min(1,abs(sitak));
            eta=1e-6;
            for i=1:m
            yk=(G1(i,:)-G(i,:))';
            if yk'*sk >eta*a
             B(n*(i-1)+1:n*i,1:n)=B(n*(i-1)+1:n*i,1:n)-(B(n*(i-1)+1:n*i,1:n)*sk*sk'*B(n*(i-1)+1:n*i,1:n))/(sk'*B(n*(i-1)+1:n*i,1:n)*sk)+(yk*yk')/(sk'*yk);
            else 
             B(n*(i-1)+1:n*i,1:n)=B(n*(i-1)+1:n*i,1:n); 
            end
            end
            if  k>=2000
                k=nan;
                nf=nan;
                ng=nan;
                break
            end
            k=k+1;
            xk=x1;
            G=G1;
        end
        t=toc;
        FF1=f(xk,d)';
        Rloopk(iLoop,j)=k;
        Rloopnf(iLoop,j)=nf;
        Rloopng(iLoop,j)=ng;
        Rloopt(iLoop,j)=t;
        Rloopchu(iLoop,j1:j1+m-1)=FF1;
        %          plot(F(1,1),F(2,1),'.k',F1(1,1),F1(2,1),'r*','MarkerSize',4);
        %          plot([F(1,1),F1(1,1)],[F(2,1),F1(2,1)],'k');
        %          %axis([0 1 0 40])
        %          xlabel({'$F_1(x)$'},'Interpreter','latex')
        %          ylabel({'$F_2(x)$'},'Interpreter','latex')
        %          title('PNR','fontname','Times New Roman','Color','k','FontSize',13)
        %          pause(0.1);
        %          hold on;
    end
    j=j+1;
    j1=j1+m;
end
% save('hanBFGSarmijo-147-.mat','Rloopchu');
% save('kBFGSarmijo-147-.mat','Rloopk');
% save('nfBFGSarmijo-147-.mat','Rloopnf');
% save('ngBFGSarmijo-147-.mat','Rloopng');
% save('tBFGSarmijo-147-.mat','Rloopt');