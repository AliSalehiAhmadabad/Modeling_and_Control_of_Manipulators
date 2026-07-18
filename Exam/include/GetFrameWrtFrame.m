function [iTj]=GetFrameWrtFrame(linkNumber_i, linkNumber_j,biTei)
% Ali Salehi Ahmadabad S6110138
%%% GetFrameWrtFrame function 
    % Inputs : 
    % linkNumber_i : number of ith link 
    % linkNumber_j: number of jth link 
    % biTei vector of matrices containing the transformation matrices
    % from link i to link i+1 for the current q.
    % The size of biTei is equal to (4,4,numberOfLinks)

    % Outputs:
    % iTj : transformationMatrix in between link i and link j for the
    % configuration described in biTei
    
iTj=eye(4);
iTjt=eye(4);
if linkNumber_i < linkNumber_j
    for i=linkNumber_i+1:linkNumber_j
        iTj=iTj*biTei(:,:,i);
    end
elseif linkNumber_i > linkNumber_j
    for a=linkNumber_j+1:linkNumber_i
        iTjt=iTjt*biTei(:,:,a);
        iTj=inv(iTjt);
    end
else
    iTj=eye(4);
end

end