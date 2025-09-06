function[matT]=RotateAboutX(theta)
matT=eye(4);
matT(2,2)=cos(theta);
matT(2,3)=-sin(theta);
matT(3,2)=sin(theta);
matT(3,3)=cos(theta);
end