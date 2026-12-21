function J = jacobian_func(Q, H, C)

Q1 = Q(1);
Q2 = Q(2);

J11 = 2*C(1,1)*Q1 + C(1,2)*Q2 - 1;
J12 = C(1,2)*Q1;
J21 = C(2,1)*Q2;
J22 = C(2,1)*Q1 + 2*C(2,2)*Q2 - 1;

J = [J11, J12; 
     J21, J22];

end