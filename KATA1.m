%% solve1
clc
clear
close all
h=1;
j1=1;
s1=1;
iterloop=200;
s=7;
TT1=zeros(200,h);
TT2=zeros(200,h);
T3=zeros(400,h);
SS1=zeros(h,1);
SS2=zeros(h,1);
%FH1=NaN*ones(100,m*h);
%FH2=NaN*ones(100,m*h);
Rloopps=zeros(h,s);
data=zeros(h,s);
for d=1:56
    m=mubiao(d);
   % 凸问题（23）
% if d==1||d==2||d==3||d==6||d==9||d==13||d==17||d==20||d==22||d==24||d==37||d==38||d==39||d==7||d==8||d==15||d==21||d==25||d==26||d==27||d==28||d==30||d==31 %凸
% %非凸问题：3个以上目标函数（18个）
% if d==43||d==36||d==44||d==47||d==49||d==50||d==53||d==54||d==45||d==48||d==51||d==52||d==55||d==46||d==56||d==18||d==33||d==19 %非凸m>3
% 非凸问题：2-3个目标函数（15个）
if d==4||d==5||d==10||d==11||d==12||d==16||d==23||d==32||d==34||d==35||d==40||d==14||d==29||d==41||d==42%非凸2-3

      %%
        S11=load('hanDSMBFGS.mat');BP11 = struct2cell(S11);F1= cell2mat(BP11);
        %front = 1;2
        %FF1(front).f1 = [];
        T1=zeros(iterloop,1);
        P1=[];
        individual1 = [];
        for i = 1:iterloop
            individual1(i).n1 = 0;
            individual1(i).p1 = [];
            for j = 1:iterloop
                less1 = 0;
                equal1 = 0;
                more1 = 0;
                for k = j1:j1+m-1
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
                T1(i)=1;
                TT1(i,d)=i;
                P1=[P1;F1(i,j1:j1+m-1)];
                % FH1(i,m*d-(m-1):m*d)=F1(i,m*d-(m-1):m*d);
            end
        end
        z1=sum(T1); %compute PF_ps,s=1
        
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
                TT2(i,d)=i;
                P2=[P2;F2(i,j1:j1+m-1)];
                %FH2(i,m*d-(m-1):m*d)=F1(i,m*d-(m-1):m*d);
            end
        end
        z2=sum(T2); %compute PF_ps,s=2
        
        %% solve3
        S13=load('hanBFGStype.mat');BP13 = struct2cell(S13);F3=cell2mat(BP13);
        %front = 1;
        %FF1(front).f1 = [];
        T3=zeros(iterloop,1);
        P3=[];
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
                        equal3= equal3+1;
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
                %pop_eva(i,target+dimension+1) = 1;
                % FF1(front).f1 = [FF1(front).f1 i];
                T3(i)=1;
                TT3(i,d)=i;
                P3=[P3;F3(i,j1:j1+m-1)];
            end
        end
        z3=sum(T3); %compute PF_ps,s=1
        
        %% solve4
        S14=load('hanBFGSwolfe.mat');BP14 = struct2cell(S14);F4=cell2mat(BP14);
        %front = 1;
        %FF1(front).f1 = [];
        T4=zeros(iterloop,1);
        P4=[];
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
                        equal4= equal4+1;
                    else
                        more4 = more4 + 1;
                    end
                end
                if less4 == 0 && equal4 ~= m
                    individual4(i).n4 = individual4(i).n4 + 1;
                elseif more4 == 0 && equal4 ~= m
                    individual4(i).p4 = [individual4(i).p4 j];
                end
            end
            if individual4(i).n4 == 0
                %pop_eva(i,target+dimension+1) = 1;
                % FF1(front).f1 = [FF1(front).f1 i];
                T4(i)=1;
                TT4(i,d)=i;
                P4=[P4;F4(i,j1:j1+m-1)];
            end
        end
        z4=sum(T4); %compute PF_ps,s=1
        
        S15=load('hanSD.mat');BP15 = struct2cell(S15);F5=cell2mat(BP15);
        %front = 1;
        %FF1(front).f1 = [];
        T5=zeros(iterloop,1);
        P5=[];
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
                        equal5= equal5+1;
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
                %pop_eva(i,target+dimension+1) = 1;
                % FF1(front).f1 = [FF1(front).f1 i];
                T5(i)=1;
                TT5(i,d)=i;
                P5=[P5;F5(i,j1:j1+m-1)];
            end
        end
        z5=sum(T5); %compute PF_ps,s=1
        
        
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
        z6=sum(T6); %compute PF_ps,s=1
        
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
        z7=sum(T7); %compute PF_ps,s=1
        
        
        HH1=union(P1,P2,'rows');%并
        HH2=union(P3,P4,'rows');
        HH3=union(P5,P6,'rows');
        HH4=union(HH1,P7,'rows');
        HH5=union(HH2,HH3,'rows');
        F8=union(HH4,HH5,'rows');
        [l,~]=size(F8);
        
        
        P8=[];
        individual8 = [];
        for i = 1:l
            individual8(i).n8 = 0;
            individual8(i).p8 = [];
            for j = 1:l
                less8 = 0;
                equal8 = 0;
                more8 = 0;
                for k = 1:m
                    if F8(i,k) < F8(j,k)
                        less8 = less8+1;
                    elseif F8(i,k) == F8(j,k)
                        equal8= equal8+1;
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
                %pop_eva(i,target+dimension+1) = 1;
                % FF1(front).f1 = [FF1(front).f1 i];
                T8(i)=1;
                TT8(i,d)=i;
                P8=[P8;F8(i,1:m)];
            end
        end
        z8=sum(T8); %compute PF_ps,s=1
        
        
        x_01=[];
        x_N11=[];
        for i=1:m
            x_01=[x_01,min(P8(:,i))];
            x_N11=[x_N11,max(P8(:,i))];
        end
        
        
        FF1= sort(P1,'ascend');
        kk1=[];
        a11=[];
        d11=[];
        for j=1:m
            kk2=(FF1(1,j)-x_01(j));
            %kk2=0;
            b11=[];
            for i=1:z1-1
                a1=(FF1(i+1,j)-FF1(i,j));
                b11=[b11;a1];
                kk2=[kk2;a1];
            end
            c11=sum(b11)/(z1-1);
            a11=[a11;c11];
            g1=(x_N11(j)-FF1(z1,j));
            kk2=[kk2;g1];
            c1=max(kk2);
            kk1=[kk1;c1];
            d11=[d11;sum(abs(b11-c11))];
        end
        ka1=max(kk1);
        FF2=sort(P2,'ascend');
        kk2=[];
        a12=[];
        d12=[];
        for j=1:m
            kk3=(FF2(1,j)-x_01(j));
            % kk3=0;
            b12=[];
            for i=1:z2-1
                a2=(FF2(i+1,j)-FF2(i,j));
                b12=[b12;a2];
                kk3=[kk3;a2];
            end
            c12=sum(b12)/(z2-1);
            a12=[a12;c12];
            g2=(x_N11(j)-FF2(z2,j));
            kk3=[kk3;g2];
            c2=max(kk3);
            kk2=[kk2;c2];
            d12=[d12;sum(abs(b12-c12))];
        end
        ka2=max(kk2);
        
        FF3= sort(P3,'ascend');
        kk3=[];
        a13=[];
        d13=[];
        for j=1:m
            kk4=(FF3(1,j)-x_01(j));
            %kk4=0;
            b13=[];
            for i=1:z3-1
                a3=(FF3(i+1,j)-FF3(i,j));
                b13=[b13;a3];
                kk4=[kk4;a3];
            end
            c13=sum(b13)/(z3-1);
            a13=[a13;c13];
            g3=(x_N11(j)-FF3(z3,j));
            kk4=[kk4;g3];
            c3=max(kk4);
            kk3=[kk3;c3];
            d13=[d13;sum(abs(b13-c13))];
        end
        ka3=max(kk3);
        
        FF4= sort(P4,'ascend');
        kk4=[];
        a14=[];
        d14=[];
        for j=1:m
            kk5=(FF4(1,j)-x_01(j));
            % kk5=0;
            b14=[];
            for i=1:z4-1
                a4=(FF4(i+1,j)-FF4(i,j));
                b14=[b14;a4];
                kk5=[kk5;a4];
            end
            c14=sum(b14)/(z4-1);
            a14=[a14;c14];
            g4=(x_N11(j)-FF4(z4,j));
            kk5=[kk5;g4];
            c4=max(kk5);
            kk4=[kk4;c4];
            d14=[d14;sum(abs(b14-c14))];
        end
        ka4=max(kk4);
        %
        FF5= sort(P5,'ascend');
        kk5=[];
        a15=[];
        d15=[];
        for j=1:m
            kk6=(FF5(1,j)-x_01(j));
            % kk5=0;
            b15=[];
            for i=1:z5-1
                a5=(FF5(i+1,j)-FF5(i,j));
                b15=[b15;a5];
                kk6=[kk6;a5];
            end
            c15=sum(b15)/(z5-1);
            a15=[a15;c15];
            g5=(x_N11(j)-FF5(z5,j));
            kk6=[kk6;g5];
            c5=max(kk6);
            kk5=[kk5;c5];
            d15=[d15;sum(abs(b15-c15))];
        end
        ka5=max(kk5);
        
        FF6= sort(P6,'ascend');
        kk6=[];
        a16=[];
        d16=[];
        for j=1:m
            kk7=(FF6(1,j)-x_01(j));
            % kk5=0;
            b16=[];
            for i=1:z6-1
                a6=(FF6(i+1,j)-FF6(i,j));
                b16=[b16;a6];
                kk7=[kk7;a6];
            end
            c16=sum(b16)/(z6-1);
            a16=[a16;c16];
            g6=(x_N11(j)-FF6(z6,j));
            kk7=[kk7;g6];
            c6=max(kk7);
            kk6=[kk6;c6];
            d16=[d16;sum(abs(b16-c16))];
        end
        ka6=max(kk6);
        
        FF7= sort(P7,'ascend');
        kk7=[];
        a17=[];
        d17=[];
        for j=1:m
            kk8=(FF7(1,j)-x_01(j));
            % kk5=0;
            b17=[];
            for i=1:z7-1
                a7=(FF7(i+1,j)-FF7(i,j));
                b17=[b17;a7];
                kk8=[kk8;a7];
            end
            c17=sum(b17)/(z7-1);
            a17=[a17;c17];
            g7=(x_N11(j)-FF7(z7,j));
            kk8=[kk8;g7];
            c7=max(kk8);
            kk7=[kk7;c7];
            d17=[d17;sum(abs(b17-c17))];
        end
        ka7=max(kk7);
        Rloopps(s1,1:s)=[ka1,ka2,ka3,ka4,ka5,ka6,ka7];%
        
        da1=[];
        for j=1:m
            de1=((FF1(1,j)-x_01(j))+(x_N11(j)-FF1(z1,j))+d11(j))/((FF1(1,j)-x_01(j))+(x_N11(j)-FF1(z1,j))+(z1-1)*a11(j));
            da1=[da1;de1];
        end
        data1=max(da1);
        da2=[];
        for j=1:m
            de2=((FF2(1,j)-x_01(j))+(x_N11(j)-FF2(z2,j))+d12(j))/((FF2(1,j)-x_01(j))+(x_N11(j)-FF2(z2,j))+(z2-1)*a12(j));
            da2=[da2;de2];
        end
        data2=max(da2);
        
        da3=[];
        for j=1:m
            de3=((FF3(1,j)-x_01(j))+(x_N11(j)-FF3(z3,j))+d13(j))/((FF3(1,j)-x_01(j))+(x_N11(j)-FF3(z3,j))+(z3-1)*a13(j));
            da3=[da3;de3];
        end
        data3=max(da3);
        
        da4=[];
        for j=1:m
            de4=((FF4(1,j)-x_01(j))+(x_N11(j)-FF4(z4,j))+d14(j))/((FF4(1,j)-x_01(j))+(x_N11(j)-FF4(z4,j))+(z4-1)*a14(j));
            da4=[da4;de4];
        end
        data4=max(da4);
        
        da5=[];
        for j=1:m
            de5=((FF5(1,j)-x_01(j))+(x_N11(j)-FF5(z5,j))+d15(j))/((FF5(1,j)-x_01(j))+(x_N11(j)-FF5(z5,j))+(z5-1)*a15(j));
            da5=[da5;de5];
        end
        data5=max(da5);
        
        da6=[];
        for j=1:m
            de6=((FF6(1,j)-x_01(j))+(x_N11(j)-FF6(z6,j))+d16(j))/((FF6(1,j)-x_01(j))+(x_N11(j)-FF6(z6,j))+(z6-1)*a16(j));
            da6=[da6;de6];
        end
        data6=max(da6);
        
        da7=[];
        for j=1:m
            de7=((FF7(1,j)-x_01(j))+(x_N11(j)-FF7(z7,j))+d17(j))/((FF7(1,j)-x_01(j))+(x_N11(j)-FF7(z7,j))+(z7-1)*a17(j));
            da7=[da7;de7];
        end
        data7=max(da7);
        data(s1,1:s)=[data1,data2,data3,data4,data5,data6,data7];%
        s1=s1+1;
    end
    j1=j1+m;
end

for ddd=1:2
    if ddd==1
        Rloopps(find(isnan(Rloopps)))=5000;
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
        %subplot(1,2,1) ;
        figure(1);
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
        
        axis([1 3.7 0 1])
        xlabel('\chi');
        ylabel('\rho(\chi)')
        %         title('\Gamma')
        title('\Gamma  (nonconvex,m>3)')
%         title('\Gamma  (convex)')
        legend('DSMBFGS','BFGS-armijo','Global BFGS','BFGS-Wolfe','SD','PRP+','HZ','location','southeast')
        
        
    elseif ddd==2
        data(find(isnan(data)))=5000;
        iter=data;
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
        %subplot(1,2,2) ;
        figure(2);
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
        axis([1 1.6 0 1])
        xlabel('\chi')
        ylabel('\rho(\chi)')
        %         title('\Delta ')
        title('\Delta (nonconvex,m>3)')
%         title('\Delta  (convex)')
        legend('DSMBFGS','BFGS-armijo','Global BFGS','BFGS-Wolfe','SD','PRP+','HZ','location','southeast')
    end
end


