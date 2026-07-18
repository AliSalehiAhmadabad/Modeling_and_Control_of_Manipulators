function [r]=GetBasicVectorWrtBase(biTei, linkNumber)
% Ali Salehi Ahmadabad S6110138
T=eye(4);
for i=1:linkNumber
   T=T*biTei(:,:,i);
end
r=T(1:3,4);
end
