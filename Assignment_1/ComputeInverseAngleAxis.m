function [A] = ComputeInverseAngleAxis(R)
RT=R.';

            theta=acos((trace(R)-1)/2);
            if theta==0
                % v is arbitrary
                v=[1,0,0];
            else
                vex=(R-RT)/2;
                v=[vex(2,3);vex(1,3);vex(2,1)]/sin(theta);
            end
            vx=[0,-v(3),v(2); v(3),0,v(1); -v(2),-v(1),0];
            R1=eye(3)+sin(theta)*vx+(1-cos(theta))*vx*vx ;
            %checking for sign of theta
            B=[];
            for i=1:3
                for j=1:3
                    if abs(R(i,j)-R1(i,j)) <= 0.001
                        B(i,j)=1;
                    else
                        B(i,j)=0;
                    end
                end
            end
            if B==ones(3)
                A=[theta,v(1),v(2),v(3)];
            else
                A=[-theta,v(1),v(2),v(3)];
            end

end



                
