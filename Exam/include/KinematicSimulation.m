function [q] = KinematicSimulation(q, q_dot, ts, q_min, q_max)
% Ali Salehi Ahmadabad S6110138
%% Kinematic Simulation function
%
% Inputs
% - q current robot configuration
% - q_dot joints velocity
% - ts sample time
% - q_min lower joints bound
% - q_max upper joints bound
%
% Outputs
% - q new joint configuration

    % Updating q
    Q=q+q_dot*ts;
    q=zeros(1,numel(q))';        
    for i=1:numel(q)
        if Q(i) <= q_min(i)
            q(i)=q_min(i);
        elseif Q(i) >= q_max(i)
            q(i)=q_max(i);
        else
            q(i)=Q(i);
        end
    end
    % Saturating the joint velocities 
    %q_dot=min(max(q_dot, -ts*(q - q_min)), ts*(q_max - q));
    q=q+q_dot*ts;

end