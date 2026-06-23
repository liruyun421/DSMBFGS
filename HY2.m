%h=75;
clc
clear
close all
s1=1;
j1=1;
%Rloophv=zeros(h,7);
for d=1:56
    m=mubiao(d);
   % 凸问题（23）
% if d==1||d==2||d==3||d==6||d==9||d==13||d==17||d==20||d==22||d==24||d==37||d==38||d==39||d==7||d==8||d==15||d==21||d==25||d==26||d==27||d==28||d==30||d==31 %凸
% %非凸问题：3个以上目标函数（18个）
% if d==43||d==36||d==44||d==47||d==49||d==50||d==53||d==54||d==45||d==48||d==51||d==52||d==55||d==46||d==56||d==18||d==33||d==19 %非凸m>3
% 非凸问题：2-3个目标函数（15个）
if d==4||d==5||d==10||d==11||d==12||d==16||d==23||d==32||d==34||d==35||d==40||d==14||d==29||d==41||d==42%非凸2-3
    P1=[];
    individual1 = [];
    %先确定等级为1的个体以及被支配的集合
    S11=load('hanDSMBFGS.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);%new
    for i = 1:200
        individual1(i).n1 = 0; %支配i的个体个数
        individual1(i).p1 = [];%被个体i支配的个体集合
        for j = 1:200
            less1 = 0;  %判断i是否可以支配j
            equal1 = 0; %判断i是否等于j，序号相同时相等
            more1 = 0;  %判断i是否被j支配
            for k = j1:j1+m-1  %在每一个目标函数中判断支配关系
                if F1(i,k) < F1(j,k)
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
        if individual1(i).n1 == 0
            %pop_eva(i,target+dimension+1) = 1;
            % FF1(front).f1 = [FF1(front).f1 i];
            P1=[P1;F1(i,j1:j1+m-1)];
        end
%         if P==[]
%            Rloophv(s1,2)=NAN;
%            continue;
%         end
    end
    PP=P1';
    F=F1(1:200,j1:j1+m-1)';
    ub = (max(F,[],2));
    [M, l] = size(PP);
    samples = 10000; %100000
    lb = min(P1)';
    F_samples = repmat(lb,1,samples) + rand(M,samples) .* repmat((ub - lb),1,samples);
    is_dominated_count = 0;
    for i = 1:samples
        for j = 1:l
            if (dominates(PP(:,j), F_samples(:,i)))
                is_dominated_count = is_dominated_count + 1;
                break;
            end
        end
    end
    Rloophv(s1,1) =(is_dominated_count / samples); 
%     s1=s1+1;
% end
%     j1=j1+m;
% end
% s1=1;
% j1=1;
% for d=1:75
%     m=mubiao(d);
  
    P2=[];
    individual1 = [];
    %先确定等级为1的个体以及被支配的集合
    S11=load('hanBFGSarmijo.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
    for i = 1:200
        individual1(i).n1 = 0; %支配i的个体个数
        individual1(i).p1 = [];%被个体i支配的个体集合
        for j = 1:200
            less1 = 0;  %判断i是否可以支配j
            equal1 = 0; %判断i是否等于j，序号相同时相等
            more1 = 0;  %判断i是否被j支配
            for k = j1:j1+m-1  %在每一个目标函数中判断支配关系
                if F1(i,k) < F1(j,k)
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
        if individual1(i).n1 == 0
            %pop_eva(i,target+dimension+1) = 1;
            % FF1(front).f1 = [FF1(front).f1 i];
            P2=[P2;F1(i,j1:j1+m-1)];
        end
    end
    PP=P2';
    F=F1(1:200,j1:j1+m-1)';
    ub = (max(F,[],2));
    [M, l] = size(PP);
    samples = 10000; %100000
    lb = min(P2)';
    F_samples = repmat(lb,1,samples) + rand(M,samples) .* repmat((ub - lb),1,samples);
    is_dominated_count = 0;
    for i = 1:samples
        for j = 1:l
            if (dominates(PP(:,j), F_samples(:,i)))
                is_dominated_count = is_dominated_count + 1;
                break;
            end
        end
    end
    Rloophv(s1,2) =(is_dominated_count / samples); 
%     s1=s1+1;
% end
%     j1=j1+m;
% end
% s1=1;
% j1=1;
% for d=1:75
%     m=mubiao(d);
 
    P3=[];
    individual1 = [];
    %先确定等级为1的个体以及被支配的集合
    S11=load('hanBFGStype.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
    for i = 1:200
        individual1(i).n1 = 0; %支配i的个体个数
        individual1(i).p1 = [];%被个体i支配的个体集合
        for j = 1:200
            less1 = 0;  %判断i是否可以支配j
            equal1 = 0; %判断i是否等于j，序号相同时相等
            more1 = 0;  %判断i是否被j支配
            for k = j1:j1+m-1  %在每一个目标函数中判断支配关系
                if F1(i,k) < F1(j,k)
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
        if individual1(i).n1 == 0
            %pop_eva(i,target+dimension+1) = 1;
            % FF1(front).f1 = [FF1(front).f1 i];
            P3=[P3;F1(i,j1:j1+m-1)];
        end
    end
    PP=P3';
    F=F1(1:200,j1:j1+m-1)';
    ub = (max(F,[],2));
    [M, l] = size(PP);
    samples = 10000; %100000
    lb = min(P3)';
    F_samples = repmat(lb,1,samples) + rand(M,samples) .* repmat((ub - lb),1,samples);
    is_dominated_count = 0;
    for i = 1:samples
        for j = 1:l
            if (dominates(PP(:,j), F_samples(:,i)))
                is_dominated_count = is_dominated_count + 1;
                break;
            end
        end
    end
    Rloophv(s1,3) =(is_dominated_count / samples); 
%     s1=s1+1;
% end
%     j1=j1+m;
% end
% 
% s1=1;
% j1=1;
% for d=1:75
%     m=mubiao(d);
 
    P4=[];
    individual1 = [];
    %先确定等级为1的个体以及被支配的集合
    S11=load('hanBFGSwolfe.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
    for i = 1:200
        individual1(i).n1 = 0; %支配i的个体个数
        individual1(i).p1 = [];%被个体i支配的个体集合
        for j = 1:200
            less1 = 0;  %判断i是否可以支配j
            equal1 = 0; %判断i是否等于j，序号相同时相等
            more1 = 0;  %判断i是否被j支配
            for k = j1:j1+m-1  %在每一个目标函数中判断支配关系
                if F1(i,k) < F1(j,k)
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
        if individual1(i).n1 == 0
            %pop_eva(i,target+dimension+1) = 1;
            % FF1(front).f1 = [FF1(front).f1 i];
            P4=[P4;F1(i,j1:j1+m-1)];
        end
    end
    PP=P4';
    F=F1(1:200,j1:j1+m-1)';
    ub = (max(F,[],2));
    [M, l] = size(PP);
    samples = 10000; %100000
    lb = min(P4)';
    F_samples = repmat(lb,1,samples) + rand(M,samples) .* repmat((ub - lb),1,samples);
    is_dominated_count = 0;
    for i = 1:samples
        for j = 1:l
            if (dominates(PP(:,j), F_samples(:,i)))
                is_dominated_count = is_dominated_count + 1;
                break;
            end
        end
    end
    Rloophv(s1,4) =(is_dominated_count / samples); 
%     s1=s1+1;
% end
%     j1=j1+m;
% end
% s1=1;
% j1=1;
% for d=1:75
%     m=mubiao(d);

    P5=[];
    individual1 = [];
    %先确定等级为1的个体以及被支配的集合
    S11=load('hanSD.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
    for i = 1:200
        individual1(i).n1 = 0; %支配i的个体个数
        individual1(i).p1 = [];%被个体i支配的个体集合
        for j = 1:200
            less1 = 0;  %判断i是否可以支配j
            equal1 = 0; %判断i是否等于j，序号相同时相等
            more1 = 0;  %判断i是否被j支配
            for k = j1:j1+m-1  %在每一个目标函数中判断支配关系
                if F1(i,k) < F1(j,k)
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
        if individual1(i).n1 == 0
            %pop_eva(i,target+dimension+1) = 1;
            % FF1(front).f1 = [FF1(front).f1 i];
            P5=[P5;F1(i,j1:j1+m-1)];
        end
    end
    PP=P5';
    F=F1(1:200,j1:j1+m-1)';
    ub = (max(F,[],2));
    [M, l] = size(PP);
    samples = 10000; %100000
    lb = min(P5)';
    F_samples = repmat(lb,1,samples) + rand(M,samples) .* repmat((ub - lb),1,samples);
    is_dominated_count = 0;
    for i = 1:samples
        for j = 1:l
            if (dominates(PP(:,j), F_samples(:,i)))
                is_dominated_count = is_dominated_count + 1;
                break;
            end
        end
    end
    Rloophv(s1,5) =(is_dominated_count / samples); 
%     s1=s1+1;
% end
%     j1=j1+m;
% end
% s1=1;
% j1=1;
% for d=1:75
%     m=mubiao(d);

    P6=[];
    individual1 = [];
    %先确定等级为1的个体以及被支配的集合
    S11=load('hanPRP.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
    for i = 1:200
        individual1(i).n1 = 0; %支配i的个体个数
        individual1(i).p1 = [];%被个体i支配的个体集合
        for j = 1:200
            less1 = 0;  %判断i是否可以支配j
            equal1 = 0; %判断i是否等于j，序号相同时相等
            more1 = 0;  %判断i是否被j支配
            for k = j1:j1+m-1  %在每一个目标函数中判断支配关系
                if F1(i,k) < F1(j,k)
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
        if individual1(i).n1 == 0
            %pop_eva(i,target+dimension+1) = 1;
            % FF1(front).f1 = [FF1(front).f1 i];
            P6=[P6;F1(i,j1:j1+m-1)];
        end
    end
    PP=P6';
    F=F1(1:200,j1:j1+m-1)';
    ub = (max(F,[],2));
    [M, l] = size(PP);
    samples = 10000; %100000
    lb = min(P6)';
    F_samples = repmat(lb,1,samples) + rand(M,samples) .* repmat((ub - lb),1,samples);
    is_dominated_count = 0;
    for i = 1:samples
        for j = 1:l
            if (dominates(PP(:,j), F_samples(:,i)))
                is_dominated_count = is_dominated_count + 1;
                break;
            end
        end
    end
    Rloophv(s1,6) =(is_dominated_count / samples); 
%     s1=s1+1;
% end
%     j1=j1+m;
% end
% s1=1;
% j1=1;
% for d=1:75
%     m=mubiao(d);

    P7=[];
    individual1 = [];
    %先确定等级为1的个体以及被支配的集合
    S11=load('hanHZ.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
    for i = 1:200
        individual1(i).n1 = 0; %支配i的个体个数
        individual1(i).p1 = [];%被个体i支配的个体集合
        for j = 1:200
            less1 = 0;  %判断i是否可以支配j
            equal1 = 0; %判断i是否等于j，序号相同时相等
            more1 = 0;  %判断i是否被j支配
            for k = j1:j1+m-1  %在每一个目标函数中判断支配关系
                if F1(i,k) < F1(j,k)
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
        if individual1(i).n1 == 0
            %pop_eva(i,target+dimension+1) = 1;
            % FF1(front).f1 = [FF1(front).f1 i];
            P7=[P7;F1(i,j1:j1+m-1)];
        end
    end
    PP=P7';
    F=F1(1:200,j1:j1+m-1)';
    ub = (max(F,[],2));
    [M, l] = size(PP);
    samples = 10000; %100000
    lb = min(P7)';
    F_samples = repmat(lb,1,samples) + rand(M,samples) .* repmat((ub - lb),1,samples);
    is_dominated_count = 0;
    for i = 1:samples
        for j = 1:l
            if (dominates(PP(:,j), F_samples(:,i)))
                is_dominated_count = is_dominated_count + 1;
                break;
            end
        end
    end
    Rloophv(s1,7) =(is_dominated_count / samples); 
    s1=s1+1;
end
    j1=j1+m;
end

h=size(Rloophv,1);
Rloopps=ones(h,7)./Rloophv;
%S11=load('Ploopps.mat');BP11 = struct2cell(S11);Rloopps = cell2mat(BP11);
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
 %% ALGORITHM1
%         plot(tx(1,:),ty(1,:),'--','Color',[0.4660,0.6740,0.1880],'LineWidth',2) %LV%newton2 
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[1,0.6,0.19],'linewidth',2)%ju%mynewton2  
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
        axis([1 11.8 0.2 1])
        xlabel('\chi')
        ylabel('\rho(\chi)')
        title('Hypervolume(nonconvex,m>3)','fontname','Times New Roman','Color','k','FontSize',13)
%         title('Hypervolume (convex)','fontname','Times New Roman','Color','k','FontSize',13)
         legend('DSMBFGS','BFGS-armijo','Global BFGS','BFGS-Wolfe','SD','PRP+','HZ','location','southeast')

%         plot(tx(1,:),ty(1,:),'--','Color',[0,0.4470,0.7410],'linewidth',2)%lan newton3
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[1,0.6,0.19],'linewidth',2)%ju%mynewton2
      
% 
%         plot(tx(1,:),ty(1,:),'--','Color',[0.97,0.84,0.4],'linewidth',2)%zi%
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[1,0.6,0.19],'linewidth',2)%ju%mynewton2
%         
% 
%         plot(tx(1,:),ty(1,:),'--','Color',[0.49,0.18,0.56],'linewidth',2)%huang%SD
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[1,0.6,0.19],'linewidth',2)%ju%mynewton2
%        

       %% ALGORITHM2
%         plot(tx(1,:),ty(1,:),'--','Color',[0.4660,0.6740,0.1880],'LineWidth',2) %LV%newton2
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[0.85,0.33,0.10],'linewidth',2)%
%     
%         plot(tx(1,:),ty(1,:),'--','Color',[0,0.4470,0.7410],'linewidth',2)%lan newton3
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[0.85,0.33,0.10],'linewidth',2)%ju%mynewto
%        
%         plot(tx(1,:),ty(1,:),'--','Color',[0.97,0.84,0.4],'linewidth',2)%zi%SD
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[0.85,0.33,0.10],'linewidth',2)%ju%mynewton2
% 
%         plot(tx(1,:),ty(1,:),'--','Color',[0.49,0.18,0.56],'linewidth',2)%huang%SD
%         hold on
%         plot(tx(2,:),ty(2,:),'-.','Color',[0.85,0.33,0.10],'linewidth',2)%ju%mynewton2
%        

