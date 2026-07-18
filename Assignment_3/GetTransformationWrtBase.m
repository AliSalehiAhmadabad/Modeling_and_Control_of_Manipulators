function [bTi] = GetTransformationWrtBase(biTei, linkNumber)
bTi=eye(4);
for i=1:linkNumber
    bTi=bTi*biTei(:,:,i);
end
end
