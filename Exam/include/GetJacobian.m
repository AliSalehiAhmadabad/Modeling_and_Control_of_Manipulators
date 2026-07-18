function J = GetJacobian(biTei, bTe, jointType)
% Ali Salehi Ahmadabad S6110138
%% GetJacobian function
% Function returning the end effector jacobian for a manipulator which current
% configuration is described by bTei.
%
% Inputs:
% - biTei: vector of matrices containing the transformation matrices from
% joint i-1 to joint i for the current configuration.
% - bTe: current transformation matrix from base to the end effector.
% - jointType: vector identifying the joint type, 0 for revolute, 1 for
% prismatic
%
% Output:
% - J: end-effector jacobian matrix
T=zeros(4,4,numel(jointType));
for i=1:numel(jointType)-1
    T(:,:,i)=GetTransformationWrtBase(biTei, i);
end
T(:,:,numel(jointType))=bTe;

top=zeros(3,numel(jointType)); 
bottom=zeros(3,numel(jointType)); 
r=zeros(3,numel(jointType));

for i=1:numel(jointType)
    if jointType(i)==0
        top(:,i)=T(1:3,3,i) ;
        r(:,i)=T(1:3,4,numel(jointType))-T(1:3,4,i) ; 
        bottom(:,i)=cross(T(1:3,3,i),r(:,i));
    elseif jointType(i)==1
        top(:,i)=zeros(3,1) ; 
        bottom(:,i)=T(1:3,3,i) ;      
    end 
end 
J=[top;bottom];
end