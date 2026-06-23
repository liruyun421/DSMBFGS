clear,clc
%% Read data
global m
global n
Loop=200;
h=56;
j=1;
j1=1;
Rloopk=zeros(Loop,h);
Rloopnf=zeros(Loop,h);
Rloopng=zeros(Loop,h);
Rloopnv=zeros(Loop,h);
Rloopt=zeros(Loop,h);
%Rloopchu=zeros(Loop,243);
 for d=1:56
for iLoop=1:Loop
 %%  Initialization
     tic;
    nv=1;
    k=1;
    nf=1;
    ng=1;
    mu=1;
    c=0.4;
    ita=0.01;
    a=0;
    alphamax=10^10;
    S1=chushi1(d);
    BP1 = struct2cell(S1);
    Mymat1 = cell2mat(BP1);
    x0=Mymat1(1:n,iLoop);
    xk=Mymat1(1:n,iLoop);
    R=g(x0,d);
    r=[];
    for i=1:m
        r1=1/max(1,norm(R(i,1:n),inf));
        r=[r,r1];
    end
    r1=repmat(r',1,n);
    F=r'.*f(xk,d);
    nf=nf+1;
    %% Solve subproblem
    H=zeros(n+1,n+1);
    H(2:n+1,2:n+1)=eye(n);
    ff=zeros(n+1,1);
    ff(1,1)=1;
    G=g(xk,d).*r1;
    ng=ng+1;
    A=zeros(m,n+1);
    A(1:m,2:n+1)=G;
    hh=-1*ones(m,1);
    A(1:m,1)=hh;
    b=zeros(m,1);
    xx=ones(n+1,1);
    [dd,sitak]= quadprog(H,ff,A,b,[],[],[],[],xx);
    nv=nv+1;
    vk=dd(2:n+1);
    fxkvk=dd(1);
    %% Set stopping precise
    epsilon = 2.22e-16;
    %% Compute direction
    dk=vk;
%     %% Compute initial step (k=1)
%     alphak=1/norm(dk);
%     alphak=max(alphak,1);
%     alphak=min(alphak,alphamax);
%% Main loop
     while 1
         if sitak>=-5*sqrt(epsilon)
          break
         end
         k=k+1;
         epsiki=10^99;
         ss=0;
         %% Inner loop
         while 1
             % Compute the stepsize satisfying the Wolfe conditions
             alphak=1;
             [alphak,nf,ng]=qwolfe2(xk,dk,alphak,alphamax,epsiki,nf,ng,r,r1,m,n,d);
             fxkvk=max(G*vk);
             xki=xk+alphak*dk;
             F1=f(xki,d);
             nf=nf+1;
             H=zeros(n+1,n+1);
             H(2:n+1,2:n+1)=eye(n);
             ff=zeros(n+1,1);
             ff(1,1)=1;
             G1=g(xki,d).*r1;
             ng=ng+1;
             A=zeros(m,n+1);
             A(1:m,2:n+1)=G1;
             hh=-1*ones(m,1);
             A(1:m,1)=hh;
             b=zeros(m,1);
             xx=ones(n+1,1);
             [d1,sitaki]= quadprog(H,ff,A,b,[],[],[],[],xx);
             nv=nv+1;
             if sitaki>=-5*sqrt(epsilon)
                 a=1;
                 break
             end
             vki=d1(2:n+1);
             fxkivki=d1(1);
             fxkvki=max(G*vki);  
             p=-fxkivki+fxkvki;     
             fxkidk=max(G1*dk);    
             fxkivk=max(G1*vk);               
             q=fxkivk-fxkvk;       
             fxkdk=max(G*dk);     
             % Compute betak
             itak=-1/(norm(dk)*min(ita,norm(vk)));
             betakiHZ=(1/(fxkidk-fxkdk))*(p-mu*fxkidk*((p+q)/(fxkidk-fxkdk)));
             betaki=max(betakiHZ,itak);
             dki=vki+betaki*dk;
             fxkidki=max(G1*dki);           
             if fxkidki<= c*fxkivki
                 break
             elseif betaki<0
                 h=max(G1*(-dk));           
                 betaki=(1-c)*fxkivki/h;
                 dki=vki+betaki*dk;
                 break
             else
               ss=ss+1;
             end
             if ss>100
                  break
              end
              epsiki=min(-0.75*(1-c)*fxkivki/betaki,fxkidk/2);
        end 
         if  k>=2000
             k=nan;
             nf=nan;
             ng=nan;
             nv=nan;
             break
         end
         if a==1    
             break
         end
         dk=dki;
         vk=vki;
         xk=xki;
         G=G1;
         fxk1dk1=max(G*dk);  
%          % Compute initial step (k>1)
%          alphak=alphak*fxkdk/fxk1dk1;
%          alphak=max(alphak,0.02);
%          alphak=min(alphak,100);
     end  
     t=toc;
     FF1=f(xk,d)';
     Rloopk(iLoop,j)=k;
     Rloopnf(iLoop,j)=nf;
     Rloopng(iLoop,j)=ng;
     Rloopnv(iLoop,j)=nv;
     Rloopt(iLoop,j)=t;
     Rloopchu(iLoop,j1:j1+m-1)=FF1;
    end
   j=j+1; 
   j1=j1+m;
end
