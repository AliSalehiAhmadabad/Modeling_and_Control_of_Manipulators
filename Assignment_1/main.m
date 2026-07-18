%MCM HW1
% BY ALI SALEHI, MEHRNAZ AMIRKALALI, MOHAMMADHOSSEIN BABA
clc;
%% Exercise 1
% 1.1. 
% Function is created and saved as "ComputeAngleAxis"
% 1.2.
theta12=45*pi/180;
v12=[1;0;0];
aRb_12 = ComputeAngleAxis(theta12, v12);

disp('aRb ex 1.2:');disp(aRb_12);
disp('theta ex 1.2:');disp(theta12);
disp('v ex 1.2:');disp(v12);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
origin = [0, 0, 0];
x_axis_end = [1, 0, 0];
y_axis_end = [0, 1, 0];
z_axis_end = [0, 0, 1];
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 1.2');
hold on;
x12_axis_end = aRb_12*[1, 0, 0].';
y12_axis_end = aRb_12*[0, 1, 0].';
z12_axis_end = aRb_12*[0, 0, 1].';
plot3([origin(1), x12_axis_end(1)], [origin(2), x12_axis_end(2)], [origin(3), x12_axis_end(3)], 'g', 'LineWidth', 1);text(x12_axis_end(1),x12_axis_end(2),x12_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y12_axis_end(1)], [origin(2), y12_axis_end(2)], [origin(3), y12_axis_end(3)], 'g', 'LineWidth', 1);text(y12_axis_end(1),y12_axis_end(2),y12_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z12_axis_end(1)], [origin(2), z12_axis_end(2)], [origin(3), z12_axis_end(3)], 'g', 'LineWidth', 1);text(z12_axis_end(1),z12_axis_end(2),z12_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% 1.3.
theta13=pi/6;
v13=[0;1;0];
aRb_13 = ComputeAngleAxis(theta13, v13);

disp('aRb ex 1.3:');disp(aRb_13);
disp('theta ex 1.3:');disp(theta13);
disp('v ex 1.3:');disp(v13);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 1.3');
hold on;
x13_axis_end = aRb_13*[1, 0, 0].';
y13_axis_end = aRb_13*[0, 1, 0].';
z13_axis_end = aRb_13*[0, 0, 1].';
plot3([origin(1), x13_axis_end(1)], [origin(2), x13_axis_end(2)], [origin(3), x13_axis_end(3)], 'g', 'LineWidth', 1);text(x13_axis_end(1),x13_axis_end(2),x13_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y13_axis_end(1)], [origin(2), y13_axis_end(2)], [origin(3), y13_axis_end(3)], 'g', 'LineWidth', 1);text(y13_axis_end(1),y13_axis_end(2),y13_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z13_axis_end(1)], [origin(2), z13_axis_end(2)], [origin(3), z13_axis_end(3)], 'g', 'LineWidth', 1);text(z13_axis_end(1),z13_axis_end(2),z13_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;
% 1.4.
theta14=3*pi/4;
v14=[0;0;1];
aRb_14 = ComputeAngleAxis(theta14, v14);

disp('aRb ex 1.4:');disp(aRb_14);
disp('theta ex 1.4:');disp(theta14);
disp('v ex 1.4:');disp(v14);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 1.4');
hold on;
x14_axis_end = aRb_14*[1, 0, 0].';
y14_axis_end = aRb_14*[0, 1, 0].';
z14_axis_end = aRb_14*[0, 0, 1].';
plot3([origin(1), x14_axis_end(1)], [origin(2), x14_axis_end(2)], [origin(3), x14_axis_end(3)], 'g', 'LineWidth', 1);text(x14_axis_end(1),x14_axis_end(2),x14_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y14_axis_end(1)], [origin(2), y14_axis_end(2)], [origin(3), y14_axis_end(3)], 'g', 'LineWidth', 1);text(y14_axis_end(1),y14_axis_end(2),y14_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z14_axis_end(1)], [origin(2), z14_axis_end(2)], [origin(3), z14_axis_end(3)], 'g', 'LineWidth', 1);text(z14_axis_end(1),z14_axis_end(2),z14_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% 1.5.
theta15=2.8;
v15=[0.3202;0.5337;0.7827];
aRb_15 = ComputeAngleAxis(theta15, v15);

disp('aRb ex 1.5:');disp(aRb_15);
disp('theta ex 1.5:');disp(theta15);
disp('v ex 1.5:');disp(v15);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 1.5');
hold on;
x15_axis_end = aRb_15*[1, 0, 0].';
y15_axis_end = aRb_15*[0, 1, 0].';
z15_axis_end = aRb_15*[0, 0, 1].';
plot3([origin(1), x15_axis_end(1)], [origin(2), x15_axis_end(2)], [origin(3), x15_axis_end(3)], 'g', 'LineWidth', 1);text(x15_axis_end(1),x15_axis_end(2),x15_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y15_axis_end(1)], [origin(2), y15_axis_end(2)], [origin(3), y15_axis_end(3)], 'g', 'LineWidth', 1);text(y15_axis_end(1),y15_axis_end(2),y15_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z15_axis_end(1)], [origin(2), z15_axis_end(2)], [origin(3), z15_axis_end(3)], 'g', 'LineWidth', 1);text(z15_axis_end(1),z15_axis_end(2),z15_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% in following 3 sub-questions we have vector p instead of v and theta
% as the question reveals p = v * theta 
% so we calculate theta = norm(p) & v=p/norm(p)
% 1.6.
p16=[0;2*pi/3;0];
theta16=norm(p16);
v16=p16/norm(p16);
aRb_16 = ComputeAngleAxis(theta16, v16);

disp('aRb ex 1.6:');disp(aRb_16);
disp('theta ex 1.6:');disp(theta16);
disp('v ex 1.6:');disp(v16);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 1.6');
hold on;
x16_axis_end = aRb_16*[1, 0, 0].';
y16_axis_end = aRb_16*[0, 1, 0].';
z16_axis_end = aRb_16*[0, 0, 1].';
plot3([origin(1), x16_axis_end(1)], [origin(2), x16_axis_end(2)], [origin(3), x16_axis_end(3)], 'g', 'LineWidth', 1);text(x16_axis_end(1),x16_axis_end(2),x16_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y16_axis_end(1)], [origin(2), y16_axis_end(2)], [origin(3), y16_axis_end(3)], 'g', 'LineWidth', 1);text(y16_axis_end(1),y16_axis_end(2),y16_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z16_axis_end(1)], [origin(2), z16_axis_end(2)], [origin(3), z16_axis_end(3)], 'g', 'LineWidth', 1);text(z16_axis_end(1),z16_axis_end(2),z16_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% 1.7.
p17=[0.25;-1.3;0.15];
theta17=norm(p17);
v17=p17/norm(p17);
aRb_17 = ComputeAngleAxis(theta17, v17);

disp('aRb ex 1.7:');disp(aRb_17);
disp('theta ex 1.7:');disp(theta17);
disp('v ex 1.7:');disp(v17);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 1.7');
hold on;
x17_axis_end = aRb_17*[1, 0, 0].';
y17_axis_end = aRb_17*[0, 1, 0].';
z17_axis_end = aRb_17*[0, 0, 1].';
plot3([origin(1), x17_axis_end(1)], [origin(2), x17_axis_end(2)], [origin(3), x17_axis_end(3)], 'g', 'LineWidth', 1);text(x17_axis_end(1),x17_axis_end(2),x17_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y17_axis_end(1)], [origin(2), y17_axis_end(2)], [origin(3), y17_axis_end(3)], 'g', 'LineWidth', 1);text(y17_axis_end(1),y17_axis_end(2),y17_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z17_axis_end(1)], [origin(2), z17_axis_end(2)], [origin(3), z17_axis_end(3)], 'g', 'LineWidth', 1);text(z17_axis_end(1),z17_axis_end(2),z17_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% 1.8.
p18=[-pi/4;-pi/3;pi/6];
theta18=norm(p18);
v18=p18/norm(p18);
aRb_18 = ComputeAngleAxis(theta18, v18);

disp('aRb ex 1.8:');disp(aRb_18);
disp('theta ex 1.8:');disp(theta18);
disp('v ex 1.8:');disp(v18);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 1.8');
hold on;
x18_axis_end = aRb_18*[1, 0, 0].';
y18_axis_end = aRb_18*[0, 1, 0].';
z18_axis_end = aRb_18*[0, 0, 1].';
plot3([origin(1), x18_axis_end(1)], [origin(2), x18_axis_end(2)], [origin(3), x18_axis_end(3)], 'g', 'LineWidth', 1);text(x18_axis_end(1),x18_axis_end(2),x18_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y18_axis_end(1)], [origin(2), y18_axis_end(2)], [origin(3), y18_axis_end(3)], 'g', 'LineWidth', 1);text(y18_axis_end(1),y18_axis_end(2),y18_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z18_axis_end(1)], [origin(2), z18_axis_end(2)], [origin(3), z18_axis_end(3)], 'g', 'LineWidth', 1);text(z18_axis_end(1),z18_axis_end(2),z18_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

%% Exercise 2
% 2.1 
% rotation matrix from <w> to frame <a>
wRa=[1 0 0;0 1 0;0 0 1];
% rotation matrix from <w> to <b> (represent 90° around z)
wRb=[0 -1 0;1 0 0;0 0 1];
% the rotation matrix between frame <a> and <b>
% [wRa][aRb]=[wRb] ==>  [aRb]=[wRb]/[wRa]
aRb=wRb/wRa;

% 2.2
A22 = ComputeInverseAngleAxis(aRb);
theta22=A22(1);
v22=A22(2:4).';
disp('aRb ex 2.1:');disp(aRb);
disp('theta ex 2.2:');disp(theta22);
disp('v ex 2.2:');disp(v22);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 2.2');
hold on;
x22_axis_end = aRb*[1, 0, 0].';
y22_axis_end = aRb*[0, 1, 0].';
z22_axis_end = aRb*[0, 0, 1].';
plot3([origin(1), x22_axis_end(1)], [origin(2), x22_axis_end(2)], [origin(3), x22_axis_end(3)], 'g', 'LineWidth', 1);text(x22_axis_end(1),x22_axis_end(2),x22_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y22_axis_end(1)], [origin(2), y22_axis_end(2)], [origin(3), y22_axis_end(3)], 'g', 'LineWidth', 1);text(y22_axis_end(1),y22_axis_end(2),y22_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z22_axis_end(1)], [origin(2), z22_axis_end(2)], [origin(3), z22_axis_end(3)], 'g', 'LineWidth', 1);text(z22_axis_end(1),z22_axis_end(2),z22_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% 2.3
wTc=[0.835959 -0.283542 -0.46986 0;0.271321 0.957764 -0.0952472 -1.23;0.47703 -0.478627 0.877583 14;0 0 0 1];
wRc=wTc(1:3,1:3);
%[wRc][cRb]=[wRb] ==>  [cRb]=[wRb]/[wRc]
cRb=wRb/wRc;
A23 = ComputeInverseAngleAxis(cRb);
theta23=A23(1);
v23=A23(2:4).';
disp('cRb ex 2.3:');disp(cRb);
disp('theta ex 2.3:');disp(theta23);
disp('v ex 2.3:');disp(v23);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 2.3');
hold on;
x23_axis_end = cRb*[1, 0, 0].';
y23_axis_end = cRb*[0, 1, 0].';
z23_axis_end = cRb*[0, 0, 1].';
plot3([origin(1), x23_axis_end(1)], [origin(2), x23_axis_end(2)], [origin(3), x23_axis_end(3)], 'g', 'LineWidth', 1);text(x23_axis_end(1),x23_axis_end(2),x23_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y23_axis_end(1)], [origin(2), y23_axis_end(2)], [origin(3), y23_axis_end(3)], 'g', 'LineWidth', 1);text(y23_axis_end(1),y23_axis_end(2),y23_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z23_axis_end(1)], [origin(2), z23_axis_end(2)], [origin(3), z23_axis_end(3)], 'g', 'LineWidth', 1);text(z23_axis_end(1),z23_axis_end(2),z23_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

%% Exercise 3
%roll-pitch-yaw defenition
r=-30*pi/180; %X
p=60*pi/180;  %Y
y=45*pi/180;  %Z
% 3.1
%rotation matrix from <w> to frame <b> by rotating around z-axes
wRb_z=[cos(y) -sin(y) 0;sin(y) cos(y) 0;0 0 1];

%rotation matrix from <w> to frame <b> by rotating around y-axes
wRb_y=[cos(p) 0 sin(p);0 1 0;-sin(p) 0 cos(p)];      

%rotation matrix from <w> to frame <b> by rotating around x-axes
wRb_x=[1 0 0;0 cos(r) -sin(r);0 sin(r) cos(r)];
disp('wRb_z ex 3.1:');disp(wRb_z);
disp('wRb_y ex 3.1:');disp(wRb_y);
disp('wRb_x ex 3.1:');disp(wRb_x);
% 3.2
% a
A32a = ComputeInverseAngleAxis(wRb_z);
theta32a=A32a(1);
v32a=A32a(2:4).';
disp('theta ex 3.2.a:');disp(theta32a);
disp('v ex 3.2.a:');disp(v32a);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 3.2.a');
hold on;
x32a_axis_end = wRb_z*[1, 0, 0].';
y32a_axis_end = wRb_z*[0, 1, 0].';
z32a_axis_end = wRb_z*[0, 0, 1].';
plot3([origin(1), x32a_axis_end(1)], [origin(2), x32a_axis_end(2)], [origin(3), x32a_axis_end(3)], 'g', 'LineWidth', 1);text(x32a_axis_end(1),x32a_axis_end(2),x32a_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y32a_axis_end(1)], [origin(2), y32a_axis_end(2)], [origin(3), y32a_axis_end(3)], 'g', 'LineWidth', 1);text(y32a_axis_end(1),y32a_axis_end(2),y32a_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z32a_axis_end(1)], [origin(2), z32a_axis_end(2)], [origin(3), z32a_axis_end(3)], 'g', 'LineWidth', 1);text(z32a_axis_end(1),z32a_axis_end(2),z32a_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;
% b
A32b = ComputeInverseAngleAxis(wRb_y);
theta32b=A32b(1);
v32b=A32b(2:4).';
disp('theta ex 3.2.b:');disp(theta32b);
disp('v ex 3.2.b:');disp(v32b);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 3.2.b');
hold on;
x32b_axis_end = wRb_y*[1, 0, 0].';
y32b_axis_end = wRb_y*[0, 1, 0].';
z32b_axis_end = wRb_y*[0, 0, 1].';
plot3([origin(1), x32b_axis_end(1)], [origin(2), x32b_axis_end(2)], [origin(3), x32b_axis_end(3)], 'g', 'LineWidth', 1);text(x32b_axis_end(1),x32b_axis_end(2),x32b_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y32b_axis_end(1)], [origin(2), y32b_axis_end(2)], [origin(3), y32b_axis_end(3)], 'g', 'LineWidth', 1);text(y32b_axis_end(1),y32b_axis_end(2),y32b_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z32b_axis_end(1)], [origin(2), z32b_axis_end(2)], [origin(3), z32b_axis_end(3)], 'g', 'LineWidth', 1);text(z32b_axis_end(1),z32b_axis_end(2),z32b_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;
% c
A32c = ComputeInverseAngleAxis(wRb_x);
theta32c=A32c(1);
v32c=A32c(2:4).';
disp('theta ex 3.2.c:');disp(theta32c);
disp('v ex 3.2.c:');disp(v32c); 
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 3.2.c');
hold on;
x32c_axis_end = wRb_x*[1, 0, 0].';
y32c_axis_end = wRb_x*[0, 1, 0].';
z32c_axis_end = wRb_x*[0, 0, 1].';
plot3([origin(1), x32c_axis_end(1)], [origin(2), x32c_axis_end(2)], [origin(3), x32c_axis_end(3)], 'g', 'LineWidth', 1);text(x32c_axis_end(1),x32c_axis_end(2),x32c_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y32c_axis_end(1)], [origin(2), y32c_axis_end(2)], [origin(3), y32c_axis_end(3)], 'g', 'LineWidth', 1);text(y32c_axis_end(1),y32c_axis_end(2),y32c_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z32c_axis_end(1)], [origin(2), z32c_axis_end(2)], [origin(3), z32c_axis_end(3)], 'g', 'LineWidth', 1);text(z32c_axis_end(1),z32c_axis_end(2),z32c_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% 3.3 
wRb_zyx=wRb_z*wRb_y*wRb_x;
A33 = ComputeInverseAngleAxis(wRb_zyx);
theta33=A33(1);
v33=A33(2:4).';
disp('R ex 3.3:');disp(wRb_zyx);
disp('theta ex 3.3:');disp(theta33);
disp('v ex 3.3:');disp(v33);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 3.3');
hold on;
x33_axis_end = wRb_zyx*[1, 0, 0].';
y33_axis_end = wRb_zyx*[0, 1, 0].';
z33_axis_end = wRb_zyx*[0, 0, 1].';
plot3([origin(1), x33_axis_end(1)], [origin(2), x33_axis_end(2)], [origin(3), x33_axis_end(3)], 'g', 'LineWidth', 1);text(x33_axis_end(1),x33_axis_end(2),x33_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y33_axis_end(1)], [origin(2), y33_axis_end(2)], [origin(3), y33_axis_end(3)], 'g', 'LineWidth', 1);text(y33_axis_end(1),y33_axis_end(2),y33_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z33_axis_end(1)], [origin(2), z33_axis_end(2)], [origin(3), z33_axis_end(3)], 'g', 'LineWidth', 1);text(z33_axis_end(1),z33_axis_end(2),z33_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

% 3.4
wRb_zxz=wRb_z*wRb_x*wRb_z;
A34 = ComputeInverseAngleAxis(wRb_zxz);
theta34=A34(1);
v34=A34(2:4).';
disp('R ex 3.4:');disp(wRb_zxz);
disp('theta ex 3.4:');disp(theta34);
disp('v ex 3.4:');disp(v34);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 3.4');
hold on;
x34_axis_end = wRb_zxz*[1, 0, 0].';
y34_axis_end = wRb_zxz*[0, 1, 0].';
z34_axis_end = wRb_zxz*[0, 0, 1].';
plot3([origin(1), x34_axis_end(1)], [origin(2), x34_axis_end(2)], [origin(3), x34_axis_end(3)], 'g', 'LineWidth', 1);text(x34_axis_end(1),x34_axis_end(2),x34_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y34_axis_end(1)], [origin(2), y34_axis_end(2)], [origin(3), y34_axis_end(3)], 'g', 'LineWidth', 1);text(y34_axis_end(1),y34_axis_end(2),y34_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z34_axis_end(1)], [origin(2), z34_axis_end(2)], [origin(3), z34_axis_end(3)], 'g', 'LineWidth', 1);text(z34_axis_end(1),z34_axis_end(2),z34_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;

%% Exercise 4
% 4.1 WITHOUT using built-in matlab functions
q=[0.1647;0.31583;0.52639;0.77204];
R_4= quatToRot(q(1),q(2),q(3),q(4));
disp('R ex 4.1:');disp(R_4);

% 4.2 Inverse Equivalent Angle-Axis
A42 = ComputeInverseAngleAxis(R_4);
theta42=A42(1);
v42=A42(2:4).';
disp('theta ex 4.2:');disp(theta42);
disp('v ex 4.2:');disp(v42);
%Plot_Rotation
figure;
axes('XGrid', 'on', 'YGrid', 'on', 'ZGrid', 'on');
hold on;
plot3([origin(1), x_axis_end(1)], [origin(2), x_axis_end(2)], [origin(3), x_axis_end(3)], 'r', 'LineWidth', 2); text(x_axis_end(1),x_axis_end(2),x_axis_end(3),'X','FontSize',8,'Color','r');
plot3([origin(1), y_axis_end(1)], [origin(2), y_axis_end(2)], [origin(3), y_axis_end(3)], 'r', 'LineWidth', 2); text(y_axis_end(1),y_axis_end(2),y_axis_end(3),'Y','FontSize',8,'Color','r');
plot3([origin(1), z_axis_end(1)], [origin(2), z_axis_end(2)], [origin(3), z_axis_end(3)], 'r', 'LineWidth', 2); text(z_axis_end(1),z_axis_end(2),z_axis_end(3),'Z','FontSize',8,'Color','r');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
title('3D XYZ Coordinate System EX 4.2');
hold on;
x42_axis_end = R_4*[1, 0, 0].';
y42_axis_end = R_4*[0, 1, 0].';
z42_axis_end = R_4*[0, 0, 1].';
plot3([origin(1), x42_axis_end(1)], [origin(2), x42_axis_end(2)], [origin(3), x42_axis_end(3)], 'g', 'LineWidth', 1);text(x42_axis_end(1),x42_axis_end(2),x42_axis_end(3),'X1','FontSize',12,'Color','g');
plot3([origin(1), y42_axis_end(1)], [origin(2), y42_axis_end(2)], [origin(3), y42_axis_end(3)], 'g', 'LineWidth', 1);text(y42_axis_end(1),y42_axis_end(2),y42_axis_end(3),'Y1','FontSize',12,'Color','g');
plot3([origin(1), z42_axis_end(1)], [origin(2), z42_axis_end(2)], [origin(3), z42_axis_end(3)], 'g', 'LineWidth', 1);text(z42_axis_end(1),z42_axis_end(2),z42_axis_end(3),'Z1','FontSize',12,'Color','g');
xlim([-1, 1]);
ylim([-1, 1]);
zlim([-1, 1]);
hold off;




















