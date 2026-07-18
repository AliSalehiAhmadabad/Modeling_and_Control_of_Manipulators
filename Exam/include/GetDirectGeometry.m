function [iTj_q] = GetDirectGeometry(q, iTj, JointType)
% Ali Salehi Ahmadabad S6110138
%%% GetDirectGeometryFunction

% Inputs: 
% q : links current position ; 
% geom_model : vector of matrices containing the transformation matrices from link
% i to link j
% jointType: vector of size numberOfLinks identiying the joint type, 0 for revolute, 1 for
% prismatic.

% Outputs :
% biTei vector of matrices containing the transformation matrices 
% from link i to link j for the input q. 
% The size of geom_model is equal to (4,4,numberOfLinks)

iTj_q=zeros(4,4,numel(JointType));
for i=1:numel(JointType)
    iTj_q(:,:,i)=DirectGeometry(q(i),iTj(:,:,i),JointType(i));
end
end