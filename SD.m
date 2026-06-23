clear,clc
%% Read data
global m
global n
yita=0.85;
epsilon=2.22e-16;
j=1;
j1=1;
h=56;
Loop=200;
Rloopk=zeros(Loop,h);
Rloopnf=zeros(Loop,h);
Rloopng=zeros(Loop,h);
Rloopt=zeros(Loop,h);
%Rloopchu=zeros(Loop,m);
for d=1:56
    
    for iLoop=1:Loop
        %%  Initialization
        tic;
        k=1;
        nf=1;
        ng=1;
        qk=1; 
        S1=chushi1(d);
        BP1=struct2cell(S1);
        Mymat1 = cell2mat(BP1);
        x0=Mymat1(1:n,iLoop);
        xk=x0;
        R=g(x0,d);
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
        Ck=F;
        %% Main loop
        while 1
            %% Solve subproblem
            H=zeros(n+1,n+1);
            H(2:n+1,2:n+1)=eye(n);
            ff=zeros(n+1,1);
            ff(1,1)=1;
            A=zeros(m,n+1);
            A(1:m,2:n+1)=G;
            h=-1*ones(m,1);
            A(1:m,1)=h;
            b=zeros(m,1);
            xx=ones(n+1,1);
            [dd,sitak]= quadprog(H,ff,A,b,[],[],[],[],xx);
            dNG=dd(2:n+1);
            %% Set stopping precise
            if abs(sitak)<=5*sqrt(epsilon)
                break
            end
                %%  armijo
          %      [alphak,nf]=armijo31_d(xk,dNG,sitak,nf,Ck,r,m,d);
                alphamax=10^10;
               alphak=1;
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
                [alphak,nf,ng]=qwolfeSD(xk,dNG,alphak,alphamax,nf,ng,r,r1,m,n,d);
                x1=xk+alphak*dNG;
                G1=g(x1,d).*r1;
                ng=ng+1;
%                 F1=f(x1,d).*r;
%                 nf=nf+1;
%                 qk1=yita*qk+1;
%                 Ck1=(yita*qk/qk1)*Ck+(1/qk1)*F1;
            if  k>=2000
                k=nan;
                nf=nan;
                ng=nan;
                break
            end
            k=k+1;
            xk=x1;
%             qk=qk1;
%             Ck=Ck1;
            G=G1;
        end
        t=toc;
        FF1=f(xk,d)';
        Rloopk(iLoop,j)=k;
        Rloopnf(iLoop,j)=nf;
        Rloopng(iLoop,j)=ng;
        Rloopt(iLoop,j)=t;
        Rloopchu(iLoop,j1:j1+m-1)=FF1;
    end
    j=j+1;
    j1=j1+m;
end

