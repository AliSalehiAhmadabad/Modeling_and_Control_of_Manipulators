function iTj_q = DirectGeometry(qi, iTj, JointType)
T=iTj(1:4,1:4);

if JointType==0 % rotational joint
    iRj=iTj(1:3,1:3);
    iRj_q=iRj*[cos(qi) -sin(qi) 0;sin(qi) cos(qi) 0;0 0 1];
    iTj_q=T;
    iTj_q(1:3,1:3)=iRj_q;
else % prismatic joint
    iTj_q=T;
    iTj_q(1:3,4)=qi;
    %if we have prismatic joint then q becomes to a 3*1 vector that shows
    %displacement in x-y-z direction
end
end