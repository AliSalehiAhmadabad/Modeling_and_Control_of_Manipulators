function [iTj]=GetFrameWrtFrame(linkNumber_i, linkNumber_j,biTei)
iTj=eye(4);
for i=linkNumber_i+1:linkNumber_j
    iTj=iTj*biTei(:,:,i);
end
end