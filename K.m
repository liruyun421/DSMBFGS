clc;clear
close all
h=56;
% S11=load('kDSMBFGS.mat');BP11 = struct2cell(S11);Mymat11 = cell2mat(BP11);%1
% S12=load('kBFGSarmijo.mat');BP12 = struct2cell(S12);Mymat12 = cell2mat(BP12);
% S13=load('kBFGStype.mat');BP13 = struct2cell(S13);Mymat13 = cell2mat(BP13);
% S14=load('kBFGSwolfe.mat');BP14 = struct2cell(S14);Mymat14 = cell2mat(BP14);
% S15=load('kSD.mat');BP15 = struct2cell(S15);Mymat15 = cell2mat(BP15);
% S16=load('kPRP.mat');BP16 = struct2cell(S16);Mymat16 = cell2mat(BP16);
% S17=load('kHZ.mat');BP17 = struct2cell(S17);Mymat17 = cell2mat(BP17);

S11=load('tDSMBFGS.mat');BP11 = struct2cell(S11);Mymat11 = cell2mat(BP11);
S12=load('tBFGSarmijo.mat');BP12 = struct2cell(S12);Mymat12 = cell2mat(BP12);
S13=load('tBFGStype.mat');BP13 = struct2cell(S13);Mymat13 = cell2mat(BP13);
S14=load('tBFGSwolfe.mat');BP14 = struct2cell(S14);Mymat14 = cell2mat(BP14);
S15=load('tSD.mat');BP15 = struct2cell(S15);Mymat15 = cell2mat(BP15);
S16=load('tPRP.mat');BP16 = struct2cell(S16);Mymat16 = cell2mat(BP16);
S17=load('tHZ.mat');BP17 = struct2cell(S17);Mymat17 = cell2mat(BP17);

s=1;
for d=1:h   %为了统计数值结果
   % 凸问题（23）
% if d==1||d==2||d==3||d==6||d==9||d==13||d==17||d==20||d==22||d==24||d==37||d==38||d==39||d==7||d==8||d==15||d==21||d==25||d==26||d==27||d==28||d==30||d==31 %凸
% %非凸问题：3个以上目标函数（18个）
% if d==43||d==36||d==44||d==47||d==49||d==50||d==53||d==54||d==45||d==48||d==51||d==52||d==55||d==46||d==56||d==18||d==33||d==19 %非凸m>3
% 非凸问题：2-3个目标函数（15个）
if d==4||d==5||d==10||d==11||d==12||d==16||d==23||d==32||d==34||d==35||d==40||d==14||d==29||d==41||d==42%非凸2-3
        p11=Mymat11(:,d);
        p12=Mymat12(:,d);
        p13=Mymat13(:,d);
        p14=Mymat14(:,d);
        p15=Mymat15(:,d);
        p16=Mymat16(:,d);
        p17=Mymat17(:,d);
        %平均值
%                 maxp11=max(p11);
%                 maxp12=max(p12);
%                 maxp13=max(p13);
%                 maxp14=max(p14);
%                 maxp15=max(p15);
%                 maxp16=max(p16);
%                 maxp17=max(p17);
%                 p11(find(isnan(p11)))=maxp11;
%                 p12(find(isnan(p12)))=maxp12;
%                 p13(find(isnan(p13)))=maxp13;
%                 p14(find(isnan(p14)))=maxp14;
%                 p15(find(isnan(p15)))=maxp15;
%                 p16(find(isnan(p16)))=maxp16;
%                 p17(find(isnan(p17)))=maxp17;
%                 s1=mean(p11,'omitnan');
%                 s2=mean(p12,'omitnan');
%                 s3=mean(p13,'omitnan');
%                 s4=mean(p14,'omitnan');
%                 s5=mean(p15,'omitnan');
%                 s6=mean(p16,'omitnan');
%                 s7=mean(p17,'omitnan');
%                     s1=mean(p11);
%                     s2=mean(p12);
%                     s3=mean(p13);
%                     s4=mean(p14);
%                     s5=mean(p15);
%                     s6=mean(p16);
%                     s7=mean(p17);
        %中位数
        p11=sort(p11);
        p12=sort(p12);
        p13=sort(p13);
        p14=sort(p14);
        p15=sort(p15);
        p16=sort(p16);
        p17=sort(p17);
        s11=p11(100)+p11(101);
        s12=p12(100)+p12(101);
        s13=p13(100)+p13(101);
        s14=p14(100)+p14(101);
        s15=p15(100)+p15(101);
        s16=p16(100)+p16(101);
        s17=p17(100)+p17(101);
        s1=s11/2;
        s2=s12/2;
        s3=s13/2;
        s4=s14/2;
        s5=s15/2;
        s6=s16/2;
        s7=s17/2;
        Rloop(s,1)=s1;
        Rloop(s,2)=s2;
        Rloop(s,3)=s3;
        Rloop(s,4)=s4;
        Rloop(s,5)=s5;
        Rloop(s,6)=s6;
        Rloop(s,7)=s7;
        s=s+1;
    end
end


k1=[];k2=[];k3=[];k4=[];k5=[];k6=[];k7=[];

for d=1:h
   % 凸问题（23）
% if d==1||d==2||d==3||d==6||d==9||d==13||d==17||d==20||d==22||d==24||d==37||d==38||d==39||d==7||d==8||d==15||d==21||d==25||d==26||d==27||d==28||d==30||d==31 %凸
% %非凸问题：3个以上目标函数（18个）
% if d==43||d==36||d==44||d==47||d==49||d==50||d==53||d==54||d==45||d==48||d==51||d==52||d==55||d==46||d==56||d==18||d==33||d==19 %非凸m>3
% 非凸问题：2-3个目标函数（15个）
if d==4||d==5||d==10||d==11||d==12||d==16||d==23||d==32||d==34||d==35||d==40||d==14||d==29||d==41||d==42%非凸2-3

        k1=[k1;Mymat11(:,d)];
        k2=[k2;Mymat12(:,d)];
        k3=[k3;Mymat13(:,d)];
        k4=[k4;Mymat14(:,d)];
        k5=[k5;Mymat15(:,d)];
        k6=[k6;Mymat16(:,d)];
        k7=[k7;Mymat17(:,d)];
    end
end
k1(find(isnan(k1)))=5000;
k2(find(isnan(k2)))=5000;
k3(find(isnan(k3)))=5000;
k4(find(isnan(k4)))=5000;
k5(find(isnan(k5)))=5000;
k6(find(isnan(k6)))=5000;
k7(find(isnan(k7)))=5000;
nfsum=[k1 k2 k3 k4 k5 k6 k7];
iter=nfsum;
[m,n]=size(iter); %n是方法
ndd=m;
for i=1:ndd
    mi=inf;
    for j=1:n
        if iter(i,j)~=0 && iter(i,j)<mi
            mi=iter(i,j);
        end
    end
    for j=1:n
        iter(i,j)=iter(i,j)/mi;
    end
end
iterinum=[];
for i=1:n
    a=unique(iter(:,i));
    na=length(a);
    iterinum=[iterinum,na];
end
tmax=max(iterinum);
tx=ones(n,tmax);
ty=ones(n,tmax);
for i=1:n
    a=unique(iter(:,i));
    na=length(a);
    e=zeros(1,na-1);
    for k=2:na
        for j=1:ndd
            if iter(j,i) <= a(k)
                e(k-1)=e(k-1)+1;
            end
        end
    end
    e=e./ndd;
    [me,ne]=size(e);
    tx(i,:)=max(a(2:na))*tx(i,:);
    ty(i,:)=max(e)*ty(i,:);
    tx(i,1:na-1)=a(2:na);
    ty(i,1:ne)=e;
end
figure(4);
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
axis([1 30 0 1]);
xlabel('\chi');
ylabel('\rho(\chi)');
% title(' CPU time (nonconvex,m>3)','fontname','Times New Roman','Color','k','FontSize',13)
title(' CPU time (nonconvex,2\leq m\leq3)','fontname','Times New Roman','Color','k','FontSize',13)
% title('Iteration (nonconvex,2\leq m\geq3)','fontname','Times New Roman','Color','k','FontSize',13)
%legend('DSMBFGS','BFGS-armijo','Global BFGS','BFGS-Wolfe','SD','location','southeast')
legend('DSMBFGS','BFGS-armijo','Global BFGS','BFGS-Wolfe','SD','PRP+','HZ','location','southeast')