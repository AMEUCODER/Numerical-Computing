M=[12 24 36 58; 2 6 8 10; 7 9 11 13];

element=M(3,4);

L3=M(3, :);

C4=M(:,4);

M1=M(2:3,2:3);

M2=flipud(M1);
M2=M([3 2 1],:);
M2=[L3;M(2, :);M(1, :);];
M2(2,:)=2;
disp("element ="); disp(element);
disp("Vecteur L3 ="); disp(L3);
disp("Vecteur C4 ="); disp(C4);
disp("Matrice M1="); disp(M1);
disp("Matrice M2=");disp(M2);