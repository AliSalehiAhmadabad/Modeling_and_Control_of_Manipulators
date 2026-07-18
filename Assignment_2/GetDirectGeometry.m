function [iTj_q] = GetDirectGeometry(q, iTj, JointType)
iTj_q=zeros(4,4,7);
for i=1:7
    iTj_q(:,:,i)=DirectGeometry(q(i),iTj(:,:,i),JointType(i));
end
end