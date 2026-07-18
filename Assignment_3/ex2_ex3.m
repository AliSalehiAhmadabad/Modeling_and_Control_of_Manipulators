%% Modelling and Control of Manipulator assignment 3 - Exercise 2 and 3: Inverse Kinematic Control
clc;
addpath('include')
model = load("panda.mat"); % don't worry about eventual warnings!
% Simulation Parameters
ts = 0.5;
t_start = 0.0;
t_end = 30.0;
t = t_start:ts:t_end;

% Initial Joints configuration
q_init = [0.0167305,-0.762614,-0.0207622,-2.34352,-0.0305686,1.53975,0.753872]';
% Joint limits
qmin = [-2.8973;-1.7628;-2.8973;-3.0718;-2.8973;-0.0175;-2.8973];
qmax = [2.8973;1.7628;2.8973;-0.0698;2.8973;3.7525;2.8973];
% Function that gives the transformation from <base> to <e-e>, given a
% configuration of the manipulator
bTe = getTransform(model.franka,[q_init',0,0],'panda_link7');%DO NOT EDIT 

% Tool frame definition
eOt = [0;0;0.2104];

phi= -44.98*pi/180;
eRt = [cos(phi) -sin(phi) 0; sin(phi) cos(phi) 0; 0 0 1];

eTt(1:3,1:3)=eRt;
eTt(1:3,4)=eOt;
eTt(4,:)=[0 0 0 1];

bTt = bTe*eTt;

% Goal definition 
bOge=[0.55;-0.3;0.2];
bOgt=[0.55;-0.3;0.2];
th=pi/6;

%% Switch between the two cases (with and without the tool frame)
tool = false; % change to true for using the tool
if tool == true % if controlling the tool frame
    tRg = [cos(th) 0 sin(th); 0 1 0; -sin(th) 0 cos(th)];
    bRg = bTt(1:3,1:3)*tRg;
    bTg(1:3,1:3)=bRg;
    bTg(1:3,4)=bOgt;
    bTg(4,:)=[0 0 0 1];
else % if controlling the ee frame
    eRg = [cos(th) 0 sin(th); 0 1 0; -sin(th) 0 cos(th)];
    bRg = bTe(1:3,1:3)*eRg;
    bTg(1:3,1:3)=bRg;
    bTg(1:3,4)=bOge;
    bTg(4,:)=[0 0 0 1];
end   

% Control Proportional Gain 
angular_gain = 0.2;
linear_gain = 0.2;
% Preallocation variables
x_dot = zeros(6,1);
lin_err = zeros(3,1);
ang_err = zeros(3,1); 
% Start the inverse kinematic control  
q = q_init;

% linerrt=[];
% angerrt=[];
% linvel=[];
% angvel=[];
% qdott=[];
count=1;

%% Simulation Loop
for i = t
    
    if tool == true %compute the error between the tool frame and goal frame
        
        % Computing transformation matrix from base to end effector 
        bTe = getTransform(model.franka,[q',0,0],'panda_link7'); %DO NOT EDIT
        tmp = geometricJacobian(model.franka,[q',0,0],'panda_link7'); %DO NOT EDIT
        bJe = tmp(1:6,1:7); %DO NOT EDIT
        %bJt
        eOt = [0;0;0.2104];

        phi= -44.98*pi/180;
        eRt = [cos(phi) -sin(phi) 0; sin(phi) cos(phi) 0; 0 0 1];

        eTt(1:3,1:3)=eRt;
        eTt(1:3,4)=eOt;
        eTt(4,:)=[0 0 0 1];

        % calculating S for transforming velocities from the end effector frame to the tool frame
        bTt = bTe*eTt;
        ve = bTe*eTt(:,4);
        ve_cross = [0 -ve(3) ve(2);ve(3) 0 -ve(1);-ve(2) ve(1) 0];
        s = [eye(3) zeros(3,3) ;ve_cross.' eye(3)];
        bJt = s*bJe;
        % lin_err
        lin_err = bTg(1:3, 4) - bTt(1:3, 4); % Computing linear error

        % ang_err

        m_e=bTt(1:3,1:3)'*bTg(1:3,1:3);
        ang_err=[m_e(3,2)-m_e(2,3);m_e(1,3)-m_e(3,1);m_e(2,1)-m_e(1,2)];
        
    else % compute the error between the e-e frame and goal frame
        % Computing transformation matrix from base to end effector 
        bTe = getTransform(model.franka,[q',0,0],'panda_link7'); %DO NOT EDIT
        % Computing end effector jacobian w.r.t. base
        tmp = geometricJacobian(model.franka,[q',0,0],'panda_link7'); %DO NOT EDIT
        bJe = tmp(1:6,1:7); %DO NOT EDIT
        % lin_err
        lin_err = bTg(1:3, 4) - bTe(1:3, 4); % Computing linear error

        % ang_err

        m_e = bTe(1:3,1:3)'*bTg(1:3,1:3);
        ang_err=[m_e(3,2)-m_e(2,3);m_e(1,3)-m_e(3,1);m_e(2,1)-m_e(1,2)];

    end
    
       
    %% Compute the reference velocities
    x_dot=[angular_gain*ang_err;linear_gain*lin_err];
   
    %% Compute desired joint velocities 
    if tool == true
        q_dot=pinv(bJt)*x_dot ;
    else
        q_dot=pinv(bJe)*x_dot ; 
    end
    
    %% Simulate the robot - implement the function KinematicSimulation()
    q = KinematicSimulation(q(1:7), q_dot,ts, qmin, qmax);
    
    % DO NOT EDIT - plot the robot moving
    %switch visuals to off for seeing only the frames
    show(model.franka,[q',0,0],'visuals','on');
    hold on
    if tool == true
        %set the window size of the figure to "full-screen" for a better visualization
        plot3(bTt(1,4),bTt(2,4),bTt(3,4),'go','LineWidth',15);
        plot3(bOgt(1),bOgt(2),bOgt(3),'ro','LineWidth',5);
    else
        plot3(bTe(1,4),bTe(2,4),bTe(3,4),'go','LineWidth',15);
        plot3(bOge(1),bOge(2),bOge(3),'ro','LineWidth',5);
    end
    hold off
    drawnow
    if(norm(x_dot) < 0.001)
        disp('REACHED THE REQUESTED GOAL POSITION')
        break
    end
    error=[norm(x_dot) norm(lin_err) norm(ang_err)];
    disp(error);
    if tool == true
        linerrt(count)=norm(lin_err);
        angerrt(count)=norm(ang_err);
        eevelt(:,count)=x_dot;
        qdott(:,count)=q_dot;
        count=count+1;
    else
        linerre(count)=norm(lin_err);
        angerre(count)=norm(ang_err);
        eevele(:,count)=x_dot;
        qdote(:,count)=q_dot;
        count=count+1;
    end
    

end
if tool == true
    figure;
    plot(linerrt,'-o');
    xlabel('Time(s)');
    ylabel('Linear Error Magnitude (m)');
    title('Evolution of Linear Error');
    hold off

    figure;
    plot(angerrt,'-o');
    xlabel('Time(s)');
    ylabel('Angular Error Magnitude (rad)');
    title('Evolution of Angular Error');
    hold off

    figure
    subplot(2,3,1); plot(eevelt(1,:),'-o'); xlabel('Time(s)'); ylabel('wx(rad/s)');subtitle('EndEffector AngularVelocity(X)')
    subplot(2,3,2); plot(eevelt(2,:),'-o'); xlabel('Time(s)'); ylabel('wy(rad/s)');subtitle('EndEffector AngularVelocity(Y)')
    subplot(2,3,3); plot(eevelt(3,:),'-o'); xlabel('Time(s)'); ylabel('wz(rad/s)');subtitle('EndEffector AngularVelocity(Z)')
    subplot(2,3,4); plot(eevelt(4,:),'-o'); xlabel('Time(s)'); ylabel('Vx(m/s)');subtitle('EndEffector LinearVelocity(X)')
    subplot(2,3,5); plot(eevelt(5,:),'-o'); xlabel('Time(s)'); ylabel('Vy(m/s)');subtitle('EndEffector LinearVelocity(Y)')
    subplot(2,3,6); plot(eevelt(6,:),'-o'); xlabel('Time(s)'); ylabel('Vz(m/s)');subtitle('EndEffector LinearVelocity(Z)')
    hold off

    figure
    subplot(3,3,1); plot(qdott(1,:),'-o'); xlabel('Time(s)'); ylabel('w1(rad/s)');subtitle('Joint1 AngularVelocity')
    subplot(3,3,2); plot(qdott(2,:),'-o'); xlabel('Time(s)'); ylabel('w2(rad/s)');subtitle('Joint2 AngularVelocity')
    subplot(3,3,3); plot(qdott(3,:),'-o'); xlabel('Time(s)'); ylabel('w3(rad/s)');subtitle('Joint3 AngularVelocity')
    subplot(3,3,4); plot(qdott(4,:),'-o'); xlabel('Time(s)'); ylabel('w4(rad/s)');subtitle('Joint4 AngularVelocity')
    subplot(3,3,5); plot(qdott(5,:),'-o'); xlabel('Time(s)'); ylabel('w5(rad/s)');subtitle('Joint5 AngularVelocity')
    subplot(3,3,6); plot(qdott(6,:),'-o'); xlabel('Time(s)'); ylabel('w6(rad/s)');subtitle('Joint6 AngularVelocity')
    subplot(3,3,7); plot(qdott(7,:),'-o'); xlabel('Time(s)'); ylabel('w7(rad/s)');subtitle('Joint7 AngularVelocity')
    hold off
else
    figure;
    plot(linerre,'-o');
    xlabel('Time(s)');
    ylabel('Linear Error Magnitude (m)');
    title('Evolution of Linear Error');
    hold off

    figure;
    plot(angerre,'-o');
    xlabel('Time(s)');
    ylabel('Angular Error Magnitude (rad)');
    title('Evolution of Angular Error');
    hold off

    figure
    subplot(2,3,1); plot(eevele(1,:),'-o'); xlabel('Time(s)'); ylabel('wx(rad/s)');subtitle('EndEffector AngularVelocity(X)')
    subplot(2,3,2); plot(eevele(2,:),'-o'); xlabel('Time(s)'); ylabel('wy(rad/s)');subtitle('EndEffector AngularVelocity(Y)')
    subplot(2,3,3); plot(eevele(3,:),'-o'); xlabel('Time(s)'); ylabel('wz(rad/s)');subtitle('EndEffector AngularVelocity(Z)')
    subplot(2,3,4); plot(eevele(4,:),'-o'); xlabel('Time(s)'); ylabel('Vx(m/s)');subtitle('EndEffector LinearVelocity(X)')
    subplot(2,3,5); plot(eevele(5,:),'-o'); xlabel('Time(s)'); ylabel('Vy(m/s)');subtitle('EndEffector LinearVelocity(Y)')
    subplot(2,3,6); plot(eevele(6,:),'-o'); xlabel('Time(s)'); ylabel('Vz(m/s)');subtitle('EndEffector LinearVelocity(Z)')
    hold off

    figure
    subplot(3,3,1); plot(qdote(1,:),'-o'); xlabel('Time(s)'); ylabel('w1(rad/s)');subtitle('Joint1 AngularVelocity')
    subplot(3,3,2); plot(qdote(2,:),'-o'); xlabel('Time(s)'); ylabel('w2(rad/s)');subtitle('Joint2 AngularVelocity')
    subplot(3,3,3); plot(qdote(3,:),'-o'); xlabel('Time(s)'); ylabel('w3(rad/s)');subtitle('Joint3 AngularVelocity')
    subplot(3,3,4); plot(qdote(4,:),'-o'); xlabel('Time(s)'); ylabel('w4(rad/s)');subtitle('Joint4 AngularVelocity')
    subplot(3,3,5); plot(qdote(5,:),'-o'); xlabel('Time(s)'); ylabel('w5(rad/s)');subtitle('Joint5 AngularVelocity')
    subplot(3,3,6); plot(qdote(6,:),'-o'); xlabel('Time(s)'); ylabel('w6(rad/s)');subtitle('Joint6 AngularVelocity')
    subplot(3,3,7); plot(qdote(7,:),'-o'); xlabel('Time(s)'); ylabel('w7(rad/s)');subtitle('Joint7 AngularVelocity')
    hold off
end

%% plot diffrence between 2 cases
%% Uncomment this section after you run the code for both cases to show the difference between them
% err_lin=linerrt-[linerre,zeros(1,11)];
% err_ang=angerrt-[angerre,zeros(1,11)];
% err_ee=eevelt-[eevele,zeros(6,11)];
% err_joints=qdott-[qdote,zeros(7,11)];
% 
%     figure;
%     plot(err_lin,'-o');
%     xlabel('Time(s)');
%     ylabel('Linear Error diffrence (m)');
%     title('Evolution of Linear Error diffrence between 2 cases');
%     hold off
% 
%     figure;
%     plot(err_ang,'-o');
%     xlabel('Time(s)');
%     ylabel('Angular Error Magnitude (rad)');
%     title('Evolution of Angular Error diffrence between 2 cases');
%     hold off
% 
%     figure
%     subplot(2,3,1); plot(err_ee(1,:),'-o'); xlabel('Time(s)'); ylabel('wx(rad/s)');subtitle('Error in EE AngularVelocity(X)')
%     subplot(2,3,2); plot(err_ee(2,:),'-o'); xlabel('Time(s)'); ylabel('wy(rad/s)');subtitle('Error in EE AngularVelocity(Y)')
%     subplot(2,3,3); plot(err_ee(3,:),'-o'); xlabel('Time(s)'); ylabel('wz(rad/s)');subtitle('Error in EE AngularVelocity(Z)')
%     subplot(2,3,4); plot(err_ee(4,:),'-o'); xlabel('Time(s)'); ylabel('Vx(m/s)');subtitle('Error in EE LinearVelocity(X)')
%     subplot(2,3,5); plot(err_ee(5,:),'-o'); xlabel('Time(s)'); ylabel('Vy(m/s)');subtitle('Error in EE LinearVelocity(Y)')
%     subplot(2,3,6); plot(err_ee(6,:),'-o'); xlabel('Time(s)'); ylabel('Vz(m/s)');subtitle('Error in EE LinearVelocity(Z)')
%     hold off
% 
%     figure
%     subplot(3,3,1); plot(err_joints(1,:),'-o'); xlabel('Time(s)'); ylabel('w1(rad/s)');subtitle('Error in Joint1')
%     subplot(3,3,2); plot(err_joints(2,:),'-o'); xlabel('Time(s)'); ylabel('w2(rad/s)');subtitle('Error in Joint2')
%     subplot(3,3,3); plot(err_joints(3,:),'-o'); xlabel('Time(s)'); ylabel('w3(rad/s)');subtitle('Error in Joint3')
%     subplot(3,3,4); plot(err_joints(4,:),'-o'); xlabel('Time(s)'); ylabel('w4(rad/s)');subtitle('Error in Joint4')
%     subplot(3,3,5); plot(err_joints(5,:),'-o'); xlabel('Time(s)'); ylabel('w5(rad/s)');subtitle('Error in Joint5')
%     subplot(3,3,6); plot(err_joints(6,:),'-o'); xlabel('Time(s)'); ylabel('w6(rad/s)');subtitle('Error in Joint6')
%     subplot(3,3,7); plot(err_joints(7,:),'-o'); xlabel('Time(s)'); ylabel('w7(rad/s)');subtitle('Error in Joint7')
%     hold off
% 





