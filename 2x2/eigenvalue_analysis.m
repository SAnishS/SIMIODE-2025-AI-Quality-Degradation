clc, clear;

H = [0.5; 0.5]; 
C = [0.4441, 0.0559; 0.2000, 0.3000];

fprintf('Eigenvalue Stability\n');

Q_guess = [0.5; 0.5]; 

options = optimset('Display', 'off'); 
Q_star = fsolve(@(Q) fixed_point_func(Q, H, C), Q_guess, options);

fprintf('\nFound Fixed Point Q*: [%.4f; %.4f]\n', Q_star(1), Q_star(2));

J_star = jacobian_func(Q_star, H, C);

disp('Jacobian Matrix J* at the Fixed Point:');
disp(J_star);

Eigenvalues = eig(J_star);

disp('Eigenvalues of J*:');
disp(Eigenvalues);

real_parts = real(Eigenvalues);

if all(real_parts < 0)
    stability = 'Stable';
elseif any(real_parts > 0)
    stability = 'Unstable';
else
    stability = 'In between?';
end

fprintf('\nFixed Point Stability: %s\n', stability);