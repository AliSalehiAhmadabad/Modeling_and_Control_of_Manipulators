function J = GetJacobian(biTei, bTe, jointType)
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
A=zeros(4,4,numel(jointType)-1);
B=eye(4);
for i=1:(numel(jointType)-1)
    B=B*biTei(:,:,i);
    A(:,:,i)=B;
end

Z=zeros(3,numel(jointType));
for i=1:(numel(jointType)-1)
    Z(:,i)=A(1:3,3,i);
end
Z(:,numel(jointType))=bTe(1:3,3);

H=zeros(3,numel(jointType));
for i=1:(numel(jointType)-1)
    H(:,i)=A(1:3,4,i);
end
H(:,numel(jointType))=bTe(1:3,4);

% - J: end-effector jacobian matrix
J=zeros(6,numel(jointType));
J(1:3,1)=cross([0;0;1],H(:,numel(jointType)));
J(4:6,1)=[0;0;1];
for i=2:numel(jointType)
    J(1:3,i)=cross(Z(:,i-1),(H(:,numel(jointType))-H(:,i-1)));
    J(4:6,i)=Z(:,i-1);
end


end