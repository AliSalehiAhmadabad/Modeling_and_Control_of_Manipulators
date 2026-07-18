function [A] = ComputeInverseAngleAxis(R)
% Ali Salehi Ahmadabad S6110138
%EULER REPRESENTATION: Given a tensor rotation matrices this function
% should output the equivalent angle-axis representation values,
% respectively 'theta' (angle), 'v' (axis) 
% SUGGESTED FUNCTIONS
    % size()
    % eye()
    % eig()
    % find()
    % abs()
    % det()
    % NB: Enter a square, 3x3 proper-orthogonal matrix to calculate its angle
    % and axis of rotation. Error messages must be displayed if the matrix
    % does not satisfy the rotation matrix criteria.
    Thres = 0.0001 ; 
    % Check matrix R to see if its size is 3x3
    if size(R,1) == 3 && size(R,2)==3

        O = R.'*R - eye(3);
        O(abs(O)<Thres)=0;
                          
        % Check matrix R to see if it is orthogonal
        if O == zeros(3)
            % Check matrix R to see if it is proper: det(R) = 1

            if abs(det(R)-1) < Thres
                % Compute the angle of rotation
                theta = acos((trace(R)-1)/2);
                % Calculate eigenvalues and eigenvectors of R
                [a,b] = eig(R);
                % Compute the axis of rotation
                
                [~,Index] = find(abs(b-1)<Thres);
                v = a(:, Index);

                %finding the sign of theta
               
                
                R_pos = ComputeAngleAxis(theta,v);
                R_neg = ComputeAngleAxis(theta,-v);

                if all(abs(R - R_pos) < Thres, "all")
                    v = v;
                elseif all(abs(R - R_neg) < Thres, "all")
                    v = -v;
                else
                    err("Something went really wrong")
                end
                
                
                
            else
              err('DETERMINANT OF THE INPUT MATRIX IS NOT 1')
            end
        else
             err('NOT ORTHOGONAL INPUT MATRIX')
        end
    else
       err('WRONG SIZE OF THE INPUT MATRIX')
    end
    A=[theta;v(1);v(2);v(3)];
end

