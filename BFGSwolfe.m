clear,clc
%% Read data
global m
global n
Loop=200;
eps=2.22e-16;
h=56;
jj=1;
j1=1;
Rloopk=zeros(Loop,h);
Rloopnf=zeros(Loop,h);
Rloopng=zeros(Loop,h);
Rloopt=zeros(Loop,h);
%Rloopchu=zeros(Loop,h);
for d=1:56
    
    for iLoop=1:200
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
            r=[r,r1];
        end
        r1=repmat(r',1,n);
        F=r'.*f(xk,d);
        nf=nf+1;
        G=R.*r1;
        B=zeros(n*m,n);
        BK=repmat(eye(n),m,1);
        while 1
             %%  求解拟牛顿方向dN,thetaN,lamdaN
            xx=zeros(n+1,1);
            fun = @(x)x(n+1);
            nonlcon=@(x)circlecon(x,G,BK,m,n);
            options = optimoptions('fmincon','Display','iter','Algorithm','sqp');%,'Algorithm','sqp'
            [dd,fval,exitflag,output,lambda] = fmincon(fun,xx,[],[],[],[],[],[],nonlcon,options);
            dk=dd(1:n);
            thetak=fval;
            lammda=lambda.ineqnonlin;
              %% 停止准则
            if abs(thetak)<=5*sqrt(eps)
                break
            end
            %% WOLFE 搜索
            %[alphak,nf,ng]=qwolfe(xk,dk,F,G,nf,ng,r,r1,m,n,d)
            alphamax=10^10;
           % alphak=1;
                              %% Compute initial step 
%             if k==1
%                 alphak=1/norm(dk);
%                 alphak=max(alphak,1);
%                 alphak=min(alphak,alphamax);
%                 fxkdk=max(G*dk);
%             else
%                 fxk1dk1=max(G*dk);
%                 alphak=alphak*fxkdk/fxk1dk1;
%                 alphak=max(alphak,0.02);
%                 alphak=min(alphak,100);
%                 fxkdk=fxk1dk1;
%             end
            alphak=1;
            [alphak,nf,ng]=qwolfe(xk,dk,alphak,alphamax,nf,ng,r,r1,m,n,d);
            x1=xk+alphak*dk;
            F1=r'.*f(x1,d);
            nf=nf+1;
            G1=g(x1,d).*r1;
            ng=ng+1;
            sk=x1-xk;
            D1=max(G1*sk);
            %% 进入求解x1处拟牛顿方向，先求解x1处的近似Hessian矩阵
            for j=1:m
                gj=G(j,:)';
                gj1=G1(j,:)';
                yk=gj1-gj;
                p=sk'*yk;
                if p>0
                    pho=1/p;
                else
                    pho=1/(D1-gj'*sk);
                end
                Bk=BK(n*(j-1)+1:n*j,1:n);
                q=(1/pho);
                B2=(q*Bk*sk*sk'*Bk)/((q-sk'*yk)^2+q*sk'*Bk*sk);
                B3=(sk'*Bk*sk)*(yk*yk')/((q-sk'*yk)^2+q*sk'*Bk*sk);
                B4=(q-sk'*yk)*((yk*sk'*Bk+Bk*sk*yk')/((q-sk'*yk)^2+q*sk'*Bk*sk));
                BK1=Bk-B2+B3+B4;
                B(n*(j-1)+1:n*j,1:n)=BK1;
            end
            if  k>=2000
                k=nan;
                nf=nan;
                ng=nan;
                break
            end
            k=k+1;
            xk=x1;
            BK=B;
            G=G1;
            F=F1;
        end
        t=toc;
        FF1=f(xk,d)';
        Rloopk(iLoop,jj)=k;
        Rloopnf(iLoop,jj)=nf;
        Rloopng(iLoop,jj)=ng;
        Rloopt(iLoop,jj)=t;
        Rloopchu(iLoop,j1:j1+m-1)=FF1;
    end
    jj=jj+1;
    j1=j1+m;
end
