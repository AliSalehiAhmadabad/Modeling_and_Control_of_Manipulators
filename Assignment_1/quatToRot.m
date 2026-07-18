function R = quatToRot(q0,q1,q2,q3)
e_x = [0,-q3,q2;
    q3,0,q1;
    -q2,-q1,0];
R = eye(3)+2*q0*e_x+2*e_x*e_x ;
end
