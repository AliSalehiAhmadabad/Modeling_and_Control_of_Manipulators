function iTj_q = DirectGeometry(qi, iTj, JointType)
% Ali Salehi Ahmadabad S6110138
% DirectGeometry Function 
% inputs: 
% qi : current link position;
% iTj is the constant transformation between the base of the link <i>
% and its follower frame <j>;
% jointType :0 for revolute, 1 for prismatic

% output :
% iTj_qi : transformation between the base of the joint <i> and its follower frame taking 
% into account the actual rotation/traslation of the joint qi

T=iTj(1:4,1:4);

if JointType==0 % rotational joint
    iRj=iTj(1:3,1:3);
    iRj_q=iRj*[cos(qi) -sin(qi) 0;sin(qi) cos(qi) 0;0 0 1];
    iTj_q=T;
    iTj_q(1:3,1:3)=iRj_q;
elseif JointType==1 % prismatic joint
    iHj=[1 0 0 0;0 1 0 0;0 0 1 qi;0 0 0 1];
    iTj_q=T*iHj;
else
    err('invalid joint type')
end
end