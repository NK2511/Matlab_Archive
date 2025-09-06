function[matT]=RotateAboutY(theta)
matT=eye(4);
matT(1,1)=cos(theta);
matT(1,3)=sin(theta);
matT(3,1)=-sin(theta);
matT(3,3)=cos(theta);
end