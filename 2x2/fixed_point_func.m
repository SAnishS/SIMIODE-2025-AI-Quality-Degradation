function f = fixed_point_func(Q, H, C)

Q1 = Q(1);
Q2 = Q(2);

f1 = H(1) + (C(1,1)*Q1*Q1 + C(1,2)*Q2*Q1) - Q1;
f2 = H(2) + (C(2,1)*Q1*Q2 + C(2,2)*Q2*Q2) - Q2;

f = [f1; f2];

end