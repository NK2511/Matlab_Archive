%main
clc; clear all;

TL1 = TranslateByVector(0,0,5)
RL2 = RotateAboutZ(pi/2);
TL3 = TranslateByVector(0,5,0)
RL4 = RotateAboutX(pi/2);

(((TL1*RL2)*TL3)*RL4)

