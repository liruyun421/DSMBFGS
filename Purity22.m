%% solve1
clc
clear
close all
h=1;
s=7;
s1=1;
j1=1;
iterloop=200;
Rloopps=zeros(h,s);
for d=1:56
    m=mubiao(d);
   % 凸问题（23）
% if d==1||d==2||d==3||d==6||d==9||d==13||d==17||d==20||d==22||d==24||d==37||d==38||d==39||d==7||d==8||d==15||d==21||d==25||d==26||d==27||d==28||d==30||d==31 %凸
% %非凸问题：3个以上目标函数（18个）
% if d==43||d==36||d==44||d==47||d==49||d==50||d==53||d==54||d==45||d==48||d==51||d==52||d==55||d==46||d==56||d==18||d==33||d==19 %非凸m>3
% 非凸问题：2-3个目标函数（15个）
if d==4||d==5||d==10||d==11||d==12||d==16||d==23||d==32||d==34||d==35||d==40||d==14||d==29||d==41||d==42%非凸2-3
        S11=load('hanDSMBFGS.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
        %front = 1;
        %FF1(front).f1 = [];
        T1=zeros(iterloop,1);
        P1=[];
        individual1 = [];
        %确定非支配点和支配点?
        for i = 1:iterloop
            individual1(i).n1 = 0; %支配i的个数
            individual1(i).p1 = [];%被i支配的集合
            for j = 1:iterloop
                less1 = 0;  %判断i是否可以支配j
                equal1 = 0; %i是否等于j
                more1 = 0;  %i 是否被j支配
                for k = j1:j1+m-1 %每个目标中判断支配关系
                    if F1(i,k) < F1(j,k)%F进来的函数值
                        less1 = less1+1;
                    elseif F1(i,k) == F1(j,k)
                        equal1= equal1+1;
                    else
                        more1 = more1 + 1;
                    end
                end
                if less1 == 0 && equal1 ~= m
                    individual1(i).n1 = individual1(i).n1 + 1;
                elseif more1 == 0 && equal1 ~= m
                    individual1(i).p1 = [individual1(i).p1 j];
                end
            end
            if individual1(i).n1 == 0  %i最小
                %pop_eva(i,target+dimension+1) = 1;
                % FF1(front).f1 = [FF1(front).f1 i];
                T1(i)=1;
                % TT1(i,d)=i;
                P1=[P1;F1(i,j1:j1+m-1)]; % 不受支配点的集合
                %FH1(i,j1:j1+m-1)=F1(i,j1:j1+m-1);
            end
        end
        SS1=sum(T1); %compute PF_ps,s=1
        
        %% solve2
        S12=load('hanBFGSarmijo.mat');BP12 = struct2cell(S12);F2=cell2mat(BP12);
        %front = 1;
        %FF2(front).f2 = [];
        P2=[];
        T2=zeros(iterloop,1);
        individual2 = [];
        for i = 1:iterloop
            individual2(i).n2 = 0;
            individual2(i).p2 = [];
            for j = 1:iterloop
                less2 = 0;
                equal2 = 0;
                more2 = 0;
                for k = j1:j1+m-1
                    if F2(i,k) < F2(j,k)
                        less2 = less2+1;
                    elseif F2(i,k) == F2(j,k)
                        equal2 = equal2+1;
                    else
                        more2 = more2 + 1;
                    end
                end
                if less2 == 0 && equal2 ~= m
                    individual2(i).n2 = individual2(i).n2 + 1;
                elseif more2 == 0 && equal2 ~= m
                    individual2(i).p2 = [individual2(i).p2 j];
                end
            end
            if individual2(i).n2 == 0
                %pop_eva(i,target+dimension+1) = 1;
                %FF2(front).f2 = [FF2(front).f2 i];
                T2(i)=1;
                % TT2(i,d)=i;
                P2=[P2;F2(i,j1:j1+m-1)];%帕雷托前沿
                %FH2(i,j1:j1+m-1)=F2(i,j1:j1+m-1);
            end
        end
        SS2=sum(T2); %compute PF_ps,s=2
        
        S13=load('hanBFGStype.mat');BP13 = struct2cell(S13);F3=cell2mat(BP13);
        P3=[];
        T3=zeros(iterloop,1);
        individual3 = [];
        for i = 1:iterloop
            individual3(i).n3 = 0;
            individual3(i).p3 = [];
            for j = 1:iterloop
                less3 = 0;
                equal3 = 0;
                more3 = 0;
                for k = j1:j1+m-1
                    if F3(i,k) < F3(j,k)
                        less3 = less3+1;
                    elseif F3(i,k) == F3(j,k)
                        equal3 = equal3+1;
                    else
                        more3 = more3 + 1;
                    end
                end
                if less3 == 0 && equal3 ~= m
                    individual3(i).n3 = individual3(i).n3 + 1;
                elseif more3 == 0 && equal3 ~= m
                    individual3(i).p3 = [individual3(i).p3 j];
                end
            end
            if individual3(i).n3 == 0
                T3(i)=1;
                P3=[P3;F3(i,j1:j1+m-1)];%帕雷托前沿
            end
        end
        SS3=sum(T3); %compute PF_ps,s=2
        
        S14=load('hanBFGSwolfe.mat');BP14 = struct2cell(S14);F4=cell2mat(BP14);
        P4=[];
        T4=zeros(iterloop,1);
        individual4 = [];
        for i = 1:iterloop
            individual4(i).n4 = 0;
            individual4(i).p4 = [];
            for j = 1:iterloop
                less4 = 0;
                equal4 = 0;
                more4 = 0;
                for k = j1:j1+m-1
                    if F4(i,k) < F4(j,k)
                        less4 = less4+1;
                    elseif F4(i,k) == F4(j,k)
                        equal4 = equal4+1;
                    else
                        more4= more4+ 1;
                    end
                end
                if less4 == 0 && equal4 ~= m
                    individual4(i).n4 = individual4(i).n4 + 1;
                elseif more4 == 0 && equal4 ~= m
                    individual4(i).p4 = [individual4(i).p4 j];
                end
            end
            if individual4(i).n4 == 0
                T4(i)=1;
                P4=[P4;F4(i,j1:j1+m-1)];%帕雷托前沿
            end
        end
        SS4=sum(T4); %compute PF_ps,s=2
        
        S15=load('hanSD.mat');BP15 = struct2cell(S15);F5=cell2mat(BP15);
        P5=[];
        T5=zeros(iterloop,1);
        individual5 = [];
        for i = 1:iterloop
            individual5(i).n5 = 0;
            individual5(i).p5 = [];
            for j = 1:iterloop
                less5 = 0;
                equal5 = 0;
                more5 = 0;
                for k = j1:j1+m-1
                    if F5(i,k) < F5(j,k)
                        less5 = less5+1;
                    elseif F5(i,k) == F5(j,k)
                        equal5 = equal5+1;
                    else
                        more5 = more5 + 1;
                    end
                end
                if less5 == 0 && equal5 ~= m
                    individual5(i).n5 = individual5(i).n5 + 1;
                elseif more5 == 0 && equal5 ~= m
                    individual5(i).p5 = [individual5(i).p5 j];
                end
            end
            if individual5(i).n5 == 0
                T5(i)=1;
                P5=[P5;F5(i,j1:j1+m-1)];%帕雷托前沿
            end
        end
        SS5=sum(T5); %compute PF_ps,s=2
        
        
        S16=load('hanPRP.mat');BP16 = struct2cell(S16);F6=cell2mat(BP16);
        %front = 1;
        %FF1(front).f1 = [];
        T6=zeros(iterloop,1);
        P6=[];
        individual6 = [];
        for i = 1:iterloop
            individual6(i).n6 = 0;
            individual6(i).p6 = [];
            for j = 1:iterloop
                less6 = 0;
                equal6 = 0;
                more6 = 0;
                for k = j1:j1+m-1
                    if F6(i,k) < F6(j,k)
                        less6 = less6+1;
                    elseif F6(i,k) == F6(j,k)
                        equal6= equal6+1;
                    else
                        more6 = more6 + 1;
                    end
                end
                if less6 == 0 && equal6 ~= m
                    individual6(i).n6 = individual6(i).n6 + 1;
                elseif more6 == 0 && equal6 ~= m
                    individual6(i).p6 = [individual6(i).p6 j];
                end
            end
            if individual6(i).n6 == 0
                %pop_eva(i,target+dimension+1) = 1;
                % FF1(front).f1 = [FF1(front).f1 i];
                T6(i)=1;
                TT6(i,d)=i;
                P6=[P6;F6(i,j1:j1+m-1)];
            end
        end
        SS6=sum(T6); %compute PF_ps,s=1
        
        S17=load('hanHZ.mat');BP17 = struct2cell(S16);F7=cell2mat(BP17);
        %front = 1;
        %FF1(front).f1 = [];
        T7=zeros(iterloop,1);
        P7=[];
        individual7 = [];
        for i = 1:iterloop
            individual7(i).n7 = 0;
            individual7(i).p7 = [];
            for j = 1:iterloop
                less7 = 0;
                equal7 = 0;
                more7 = 0;
                for k = j1:j1+m-1
                    if F7(i,k) < F7(j,k)
                        less7 = less7+1;
                    elseif F7(i,k) == F7(j,k)
                        equal7= equal7+1;
                    else
                        more7 = more7 + 1;
                    end
                end
                if less7 == 0 && equal7 ~= m
                    individual7(i).n7 = individual7(i).n7 + 1;
                elseif more7 == 0 && equal7 ~= m
                    individual7(i).p7 = [individual7(i).p7 j];
                end
            end
            if individual7(i).n7 == 0
                %pop_eva(i,target+dimension+1) = 1;
                % FF1(front).f1 = [FF1(front).f1 i];
                T7(i)=1;
                TT7(i,d)=i;
                P7=[P7;F5(i,j1:j1+m-1)];
            end
        end
        SS7=sum(T7); %compute PF_ps,s=1
        
        
        %% compute PF_p
        HH1=union(P1,P2,'rows');%并
        HH2=union(P3,P4,'rows');
        HH3=union(P5,P6,'rows');
        HH4=union(HH1,P7,'rows');
        HH5=union(HH2,HH3,'rows');
        HH=union(HH4,HH5,'rows');
        
        
        %     HH1=union(P1,P2,'rows');      %union用于计算两个输入数组的并集的函数
        %     HH2=union(HH1,P3,'rows');
        %     HH3=union(HH2,P4,'rows');
        %     HH=union(HH3,P5,'rows');
        hh=size(HH,1);
        F8(1:hh,j1:j1+m-1)=HH;
        front=1;
        P8=[];
        TT8=zeros(hh,1);
        individual8 = [];
        for i = 1:hh
            individual8(i).n8 = 0;
            individual8(i).p8 = [];
            for j = 1:hh
                less8 = 0;
                equal8 = 0;
                more8 = 0;
                for k =j1:j1+m-1
                    if F8(i,k) < F8(j,k)
                        less8 = less8+1;
                    elseif F8(i,k) == F8(j,k)
                        equal8 = equal8+1;
                    else
                        more8 = more8 + 1;
                    end
                end
                if less8 == 0 && equal8 ~= m
                    individual8(i).n8 = individual8(i).n8 + 1;
                elseif more8 == 0 && equal8 ~= m
                    individual8(i).p8 = [individual8(i).p8 j];
                end
            end
            if individual8(i).n8 == 0
                T8(i,d)=1;
                TT8(i)=1;
                P8=[P8;F8(i,j1:j1+m-1)];
            end
        end
        SS8=sum(TT8);
        Z1=intersect(P1,P8,'rows'); %compute PF_ps与F_P的交，相同列数的矩阵，返回完全相等的行
        a1=size(Z1,1);
        Z2=intersect(P2,P8,'rows'); %compute PF_ps与F_p的交
        a2=size(Z2,1);
        Z3=intersect(P3,P8,'rows'); %compute PF_ps与F_P的交，相同列数的矩阵，返回完全相等的行
        a3=size(Z3,1);
        Z4=intersect(P4,P8,'rows'); %compute PF_ps与F_p的交
        a4=size(Z4,1);
        Z5=intersect(P5,P8,'rows'); %compute PF_ps与F_p的交
        a5=size(Z5,1);
        Z6=intersect(P6,P8,'rows'); %compute PF_ps与F_p的交
        a6=size(Z6,1);
        Z7=intersect(P7,P8,'rows'); %compute PF_ps与F_p的交
        a7=size(Z7,1);
        tps1=a1/SS8;
        tps2=a2/SS8;
        tps3=a3/SS8;
        tps4=a4/SS8;
        tps5=a5/SS8;
        tps6=a6/SS8;
        tps7=a7/SS8;
        Rloop(s1,1:s)=[tps1,tps2,tps3,tps4,tps5,tps6,tps7];
        tp1_=1/tps1;
        tp2_=1/tps2;
        tp3_=1/tps3;
        tp4_=1/tps4;
        tp5_=1/tps5;
        tp6_=1/tps6;
        tp7_=1/tps7;
        Rloopps(s1,1:s)=[tp1_,tp2_,tp3_,tp4_,tp5_,tp6_,tp7_];
        s1=s1+1;
    end
    j1=j1+m;
end
Rloopps(find(isinf(Rloopps)))=100;
iter=Rloopps;
[m,n]=size(iter);
ndd=m;
% 计算每个求解器的性能比（每行除以该行最小值）
for i = 1:ndd
    mi = inf;
    for j = 1:n
        if iter(i, j) ~= 0 && iter(i, j) < mi
            mi = iter(i, j);
        end
    end
    for j = 1:n
        iter(i, j) = iter(i, j) / mi;
    end
end

% 预分配存储不同性能比个数
iterinum = zeros(1, n);
for i = 1:n
    a = unique(iter(:, i));
    iterinum(i) = length(a);
end
tmax = max(iterinum);    % 最大不同性能比个数（含 τ=1）

% 初始化 tx, ty（横纵坐标矩阵）
tx = ones(n, tmax);
ty = ones(n, tmax);

for i = 1:n
    a = unique(iter(:, i));
    na = length(a);
    
    % 计算 ρ_s(1)：性能比恰好等于 1 的问题比例
    rho1 = sum(iter(:, i) == 1) / ndd;
    tx(i, 1) = 1;
    ty(i, 1) = rho1;
    
    if na > 1
        % 计算 τ = a(2) ... a(end) 对应的累积概率
        e = zeros(1, na - 1);
        for k = 2:na
            cnt = sum(iter(:, i) <= a(k));
            e(k - 1) = cnt / ndd;
        end
        % 存储 τ > 1 的点
        tx(i, 2:na) = a(2:na)';
        ty(i, 2:na) = e;
    end
    
    % 水平延伸：填充剩余列至 tmax，使用最后一个 τ 和概率 1
    if na + 1 <= tmax
        last_tau = a(end);
        tx(i, na+1:end) = last_tau;
        ty(i, na+1:end) = 1;
    end
end
figure(1)
plot(tx(1,:),ty(1,:),'-*','MarkerIndices',1,'Color',[0.85,0.33,0.10],'linewidth',1.5)
hold on
plot(tx(2,:),ty(2,:),'-.*','MarkerIndices',1,'Color',[0.72,0.27,1],'linewidth',1.5)
hold on
plot(tx(3,:),ty(3,:),'-.*','MarkerIndices',1,'Color',[0,0.5,0.8410],'linewidth',1.5)
hold on
plot(tx(4,:),ty(4,:),'-.*','MarkerIndices',1,'Color',[0.56,0.73,0.29],'linewidth',1.5)
hold on
plot(tx(5,:),ty(5,:),'-.*','MarkerIndices',1,'Color',[0.93,0.69,0.13],'linewidth',1.5)
hold on
plot(tx(6,:),ty(6,:),'-.*','MarkerIndices',1,'Color',[1,0.5,0.8],'linewidth',1.5)
hold on
plot(tx(7,:),ty(7,:),'-.*','MarkerIndices',1,'Color',[0.56,0.38,0.2],'linewidth',1.5)
hold on
axis([1 4 0 1])
xlabel('\chi')
ylabel('\rho(\chi)')
% title('Purity','fontname','Times New Roman','Color','k','FontSize',13);
% title('Purity (nonconvex,m:2-3)','fontname','Times New Roman','Color','k','FontSize',13);
title('Purity (nonconvex, m> 3)','fontname','Times New Roman','Color','k','FontSize',13);
%legend('DSMBFGS','BFGS-armijo','Global BFGS','BFGS-Wolfe','SD','location','southeast')
legend('DSMBFGS','BFGS-armijo','Global BFGS','BFGS-Wolfe','SD','PRP+','HZ','location','southeast')


