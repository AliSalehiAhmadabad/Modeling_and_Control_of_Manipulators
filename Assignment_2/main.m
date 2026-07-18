clc;
clear;
close all;
%% Q1.1
geom_model = BuildTree();
disp('geom_model');disp(geom_model);
numberOfLinks=7;
linkType=[0 0 0 0 0 0 0];
bri= zeros(3,numberOfLinks);       
bTi = zeros(4,4,numberOfLinks);     
iTj = zeros(4,4,1);
%% Q1.2
% Q1.2.1
q1_2_1=[0 0 0 0 0 0 0];
biTei_121 = GetDirectGeometry(q1_2_1,geom_model,linkType);
disp('biTei ex 1.2.1:');disp(biTei_121);
% Q1.2.2
q1_2_2=[0 0 0 0 0 pi/2 0];
biTei_122 = GetDirectGeometry(q1_2_2,geom_model,linkType);
disp('biTei ex 1.2.2:');disp(biTei_122);
% Q1.2.3
q1_2_3=[0 pi/2 0 -pi/2 0 0 0];
biTei_123 = GetDirectGeometry(q1_2_3,geom_model,linkType);
disp('biTei ex 1.2.3:');disp(biTei_123);
% Q1.2.4
q1_2_4=[pi/4 pi/2 -pi/8 -pi/2 pi/4 2*pi/3 0];
biTei_124 = GetDirectGeometry(q1_2_4,geom_model,linkType);
disp('biTei ex 1.2.4:');disp(biTei_124);
%% Q1.3
%transformation martix between any two links
k=0;
for i=1:(numberOfLinks-1)
    for j=(i+1):numberOfLinks
        k=k+1;
        iTj(:,:,k) = GetFrameWrtFrame(i,j,geom_model);
    end
end
%transformation martix between link 1&2
iTj_1_2=iTj(:,:,1);
%transformation martix between link 1&3
iTj_1_3=iTj(:,:,2);
%transformation martix between link 1&4
iTj_1_4=iTj(:,:,3);
%transformation martix between link 1&5
iTj_1_5=iTj(:,:,4);
%transformation martix between link 1&6
iTj_1_6=iTj(:,:,5);
%transformation martix between link 1&7
iTj_1_7=iTj(:,:,6);

%transformation martix between link 2&3
iTj_2_3=iTj(:,:,7);
%transformation martix between link 2&4
iTj_2_4=iTj(:,:,8);
%transformation martix between link 2&5
iTj_2_5=iTj(:,:,9);
%transformation martix between link 2&6
iTj_2_6=iTj(:,:,10);
%transformation martix between link 2&7
iTj_2_7=iTj(:,:,11);

%transformation martix between link 3&4
iTj_3_4=iTj(:,:,12);
%transformation martix between link 3&5
iTj_3_5=iTj(:,:,13);
%transformation martix between link 3&6
iTj_3_6=iTj(:,:,14);
%transformation martix between link 3&7
iTj_3_7=iTj(:,:,15);

%transformation martix between link 4&5
iTj_4_5=iTj(:,:,16);
%transformation martix between link 4&6
iTj_4_6=iTj(:,:,17);
%transformation martix between link 4&7
iTj_4_7=iTj(:,:,18);

%transformation martix between link 5&6
iTj_5_6=iTj(:,:,19);
%transformation martix between link 5&7
iTj_5_7=iTj(:,:,20);

%transformation martix between link 6&7
iTj_6_7=iTj(:,:,21);



%transformation matrix between a link and the base
for i =1:numberOfLinks
    bTi(:,:,i)= GetTransformationWrtBase(geom_model,i);
end


%the corresponding distance vectors
for i = 1:numberOfLinks
    bri(:,i) = GetBasicVectorWrtBase(geom_model,i);
end

%% Q1.4
% Q1.4.1
qi_1_4_1=[0 0 0 0 0 0 0];
Ti_141 = GetDirectGeometry(qi_1_4_1,geom_model,linkType);
qf_1_4_1=[pi/4, pi/2, -pi/8, -pi/2, pi/4, 2*pi/3, 0];
Tf_141 = GetDirectGeometry(qf_1_4_1,geom_model,linkType);
ri_141=zeros(3,7);
for i = 1:numberOfLinks
    ri_141(:,i) = GetBasicVectorWrtBase(Ti_141,i);
end
xi141=ri_141(1,:);
yi141=ri_141(2,:);
zi141=ri_141(3,:);
rf_141=zeros(3,7);
for i = 1:numberOfLinks
    rf_141(:,i) = GetBasicVectorWrtBase(Tf_141,i);
end
xf141=rf_141(1,:);
yf141=rf_141(2,:);
zf141=rf_141(3,:);

figure;
plot3(xi141, yi141, zi141, 'ro-', 'MarkerSize', 10, 'LineWidth',2);
hold on;
plot3(xf141, yf141, zf141, 'go-', 'MarkerSize', 5, 'LineWidth',1);
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
title('3D Line Plot of ex.1.4.1');
legend('Initial Position', 'Final Position')
grid on;
hold off;

% Q1.4.2
qi_1_4_2=[0 pi/2 0 -pi/2 0 0 0];
Ti_142 = GetDirectGeometry(qi_1_4_2,geom_model,linkType);
qf_1_4_2=[0 0 0 0 0 0 0];
Tf_142 = GetDirectGeometry(qf_1_4_2,geom_model,linkType);
ri_142=zeros(3,7);
for i = 1:numberOfLinks
    ri_142(:,i) = GetBasicVectorWrtBase(Ti_142,i);
end
xi142=ri_142(1,:);
yi142=ri_142(2,:);
zi142=ri_142(3,:);
rf_142=zeros(3,7);
for i = 1:numberOfLinks
    rf_142(:,i) = GetBasicVectorWrtBase(Tf_142,i);
end
xf142=rf_142(1,:);
yf142=rf_142(2,:);
zf142=rf_142(3,:);

figure;
plot3(xi142, yi142, zi142, 'ro-', 'MarkerSize', 10, 'LineWidth',2);
hold on;
plot3(xf142, yf142, zf142, 'go-', 'MarkerSize', 5, 'LineWidth',1);
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
title('3D Line Plot of ex.1.4.2');
legend('Initial Position', 'Final Position')
grid on;
hold off;

% Q1.4.3
qi_1_4_3=[1.3 0.1 0.1 1 0.2 0.3 1.3];
Ti_143 = GetDirectGeometry(qi_1_4_3,geom_model,linkType);
qf_1_4_3=[2 2 2 2 2 2 2];
Tf_143 = GetDirectGeometry(qf_1_4_3,geom_model,linkType);
ri_143=zeros(3,7);
for i = 1:numberOfLinks
    ri_143(:,i) = GetBasicVectorWrtBase(Ti_143,i);
end
xi143=ri_143(1,:);
yi143=ri_143(2,:);
zi143=ri_143(3,:);
rf_143=zeros(3,7);
for i = 1:numberOfLinks
    rf_143(:,i) = GetBasicVectorWrtBase(Tf_143,i);
end
xf143=rf_143(1,:);
yf143=rf_143(2,:);
zf143=rf_143(3,:);

figure;
plot3(xi143, yi143, zi143, 'ro-', 'MarkerSize', 10, 'LineWidth',2);
hold on;
plot3(xf143, yf143, zf143, 'go-', 'MarkerSize', 5, 'LineWidth',1);
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
title('3D Line Plot of ex.1.4.3');
legend('Initial Position', 'Final Position')
grid on;
hold off;

%% Q1.5
%Test algorithm by changing one joint position at the time and plot the
%results  obtained for at least 3 configurations
% Q1.5.1
% 90 degree change in link_2 position 
qi_1_5_1=[0 0 0 0 0 0 0];
Ti_151 = GetDirectGeometry(qi_1_5_1,geom_model,linkType);
qf_1_5_1=[0, pi/2, 0, 0, 0, 0, 0];
Tf_151 = GetDirectGeometry(qf_1_5_1,geom_model,linkType);
ri_151=zeros(3,7);
for i = 1:numberOfLinks
    ri_151(:,i) = GetBasicVectorWrtBase(Ti_151,i);
end
xi151=ri_151(1,:);
yi151=ri_151(2,:);
zi151=ri_151(3,:);
rf_151=zeros(3,7);
for i = 1:numberOfLinks
    rf_151(:,i) = GetBasicVectorWrtBase(Tf_151,i);
end
xf151=rf_151(1,:);
yf151=rf_151(2,:);
zf151=rf_151(3,:);

figure;
plot3(xi151, yi151, zi151, 'ro-', 'MarkerSize', 10, 'LineWidth',2);
hold on;
plot3(xf151, yf151, zf151, 'go-', 'MarkerSize', 5, 'LineWidth',1);
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
title('3D Line Plot of ex.1.5.1');
legend('Initial Position', 'Final Position')
grid on;
hold off;
% Q1.5.2
% 90 degree change in link_4 position
qi_1_5_2=[0 0 0 0 0 0 0];
Ti_152 = GetDirectGeometry(qi_1_5_2,geom_model,linkType);
qf_1_5_2=[0, 0, 0, pi/2, 0, 0, 0];
Tf_152 = GetDirectGeometry(qf_1_5_2,geom_model,linkType);
ri_152=zeros(3,7);
for i = 1:numberOfLinks
    ri_152(:,i) = GetBasicVectorWrtBase(Ti_152,i);
end
xi152=ri_152(1,:);
yi152=ri_152(2,:);
zi152=ri_152(3,:);
rf_152=zeros(3,7);
for i = 1:numberOfLinks
    rf_152(:,i) = GetBasicVectorWrtBase(Tf_152,i);
end
xf152=rf_152(1,:);
yf152=rf_152(2,:);
zf152=rf_152(3,:);

figure;
plot3(xi152, yi152, zi152, 'ro-', 'MarkerSize', 10, 'LineWidth',2);
hold on;
plot3(xf152, yf152, zf152, 'go-', 'MarkerSize', 5, 'LineWidth',1);
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
title('3D Line Plot of ex.1.5.2');
legend('Initial Position', 'Final Position')
grid on;
hold off;
% Q1.5.3
% 90 degree change in link_6 position 
qi_1_5_3=[0 0 0 0 0 0 0];
Ti_153 = GetDirectGeometry(qi_1_5_3,geom_model,linkType);
qf_1_5_3=[0, 0, 0, 0, 0, pi/2, 0];
Tf_153 = GetDirectGeometry(qf_1_5_3,geom_model,linkType);
ri_153=zeros(3,7);
for i = 1:numberOfLinks
    ri_153(:,i) = GetBasicVectorWrtBase(Ti_153,i);
end
xi153=ri_153(1,:);
yi153=ri_153(2,:);
zi153=ri_153(3,:);
rf_153=zeros(3,7);
for i = 1:numberOfLinks
    rf_153(:,i) = GetBasicVectorWrtBase(Tf_153,i);
end
xf153=rf_153(1,:);
yf153=rf_153(2,:);
zf153=rf_153(3,:);

figure;
plot3(xi153, yi153, zi153, 'ro-', 'MarkerSize', 10, 'LineWidth',2);
hold on;
plot3(xf153, yf153, zf153, 'go-', 'MarkerSize', 5, 'LineWidth',1);
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
title('3D Line Plot of ex.1.5.3');
legend('Initial Position', 'Final Position')
grid on;
hold off;

