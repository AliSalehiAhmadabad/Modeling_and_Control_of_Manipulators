%% Modelling and Control of Manipulator assignment 3 - Exercise 1: Jacobian matrix
clc;
close all;
% The same model of assignment 2
geom_model = BuildTree();
numberOfLinks = size(geom_model,3); % number of manipulator's links.
linkType = zeros(numberOfLinks,1); % specify two possible link type: Rotational, Prismatic.
bTi = zeros(4,4,numberOfLinks);% Trasformation matrix i-th link w.r.t. base

% Initial joint configuration 
q1 = [1.8,1.8,1.8,1.8,1.8,1.8,1.8];
q2 = [0.3 1.4 0.1 2 0 1.3 0];
q3 = [0 0.1 0.2 0.3 0.4 0.5 0];
q4 = [1 1 1 1 1 1 1];

%% Compute direct geometry
T1=GetDirectGeometry(q1,geom_model,linkType);
T2=GetDirectGeometry(q2,geom_model,linkType);
T3=GetDirectGeometry(q3,geom_model,linkType);
T4=GetDirectGeometry(q4,geom_model,linkType);

% Compute the transformation w.r.t. the base
bTe1=GetTransformationWrtBase(T1,7);
bTe2=GetTransformationWrtBase(T2,7);
bTe3=GetTransformationWrtBase(T3,7);
bTe4=GetTransformationWrtBase(T4,7);

% Computing end effector jacobian 
J1=GetJacobian(T1,bTe1,linkType);
J2=GetJacobian(T2,bTe2,linkType);
J3=GetJacobian(T3,bTe3,linkType);
J4=GetJacobian(T4,bTe4,linkType);


