function R = ComputeAngleAxis(theta,v)
% Ali Salehi Ahmadabad S6110138
vx=[0,-v(3),v(2);
    v(3),0,-v(1);
    -v(2),v(1),0];
R = eye(3)+sin(theta)*vx+(1-cos(theta))*vx*vx ;
end
