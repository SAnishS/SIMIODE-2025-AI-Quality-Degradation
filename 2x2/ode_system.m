function dQdt = untitled(t, Q, H, C)
    Q1 = Q(1); 
    Q2 = Q(2);

    dQ1dt = H(1) + (C(1,1)*Q1*Q1 + C(1,2)*Q2*Q1) - Q1;
    dQ2dt = H(2) + (C(2,1)*Q1*Q2 + C(2,2)*Q2*Q2) - Q2;

    dQdt = [dQ1dt; dQ2dt];
end