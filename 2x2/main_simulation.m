clc, clear, close all;

H = [0.8240; 0.6249]; 
C = [0.0253, 0.1507; 0.1111, 0.2640];

fprintf('H = [%.4f; %.4f]\n', H(1), H(2));
disp('C matrix:');
disp(C);


tspan = [0 50];  
Q0 = [0; 0]; 


[t, Q] = ode45(@(t, Q) ode_system(t, Q, H, C), tspan, Q0);


figure;
plot(t, Q(:,1), 'b-', 'LineWidth', 2);
hold on;
plot(t, Q(:,2), 'r--', 'LineWidth', 2);
title('ODE System Simulation');
xlabel('Time (t)');
ylabel('Q_i');
legend('Q_1', 'Q_2', 'Location', 'best');
grid on;