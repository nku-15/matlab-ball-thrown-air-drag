 Day 1 :Ball thrown with NO air
clear all

v0    = 60;      % starting speed (m/s)
angle = 45;      % throwing angle (degrees)
g     = 9.81;    % gravity

t_total = 2*v0*sind(angle)/g;     % how long the ball stays in the air
t = linspace(0, t_total, 100);    % 100 moments in time

x = v0*cosd(angle)*t;                 % how far it goes
y = v0*sind(angle)*t - 0.5*g*t.^2;    % how high it is

plot(x, y, 'b', 'LineWidth', 2)
xlabel('Distance (m)')
ylabel('Height (m)')
title('Ball thrown at 45 degrees (no air)')
grid on
axis equal


Day 2: Ball thrown: NO air (blue) vs WITH air (red)

clear all
% --- 1. SETTINGS ---
v0    = 30;      % starting speed (m/s)
angle = 45;      % throwing angle (degrees)
g     = 9.81;    % gravity

m   = 0.5;       % ball mass (kg)
r   = 0.05;      % ball radius (m)
Cd  = 0.47;      % drag number for a sphere
rho = 1.225;     % air density (kg/m^3)
A   = pi*r^2;    % front area of the ball
c   = 0.5*rho*Cd*A/m;   % "air push strength"

% --- 2. NO AIR (same as Day 1) ---
t_total = 2*v0*sind(angle)/g;
t  = linspace(0, t_total, 100);
x1 = v0*cosd(angle)*t;
y1 = v0*sind(angle)*t - 0.5*g*t.^2;

% --- 3. WITH AIR (ode45) ---
% s = [x; y; speed_in_x; speed_in_y]
s0  = [0; 0; v0*cosd(angle); v0*sind(angle)];
rhs = @(t,s) [s(3); s(4); -c*norm(s(3:4))*s(3); -g - c*norm(s(3:4))*s(4)];
[t2, S] = ode45(rhs, [0 10], s0);
x2 = S(:,1);
y2 = S(:,2);

% --- 3b. STOP AT THE GROUND ---
i = find(y2 < 0, 1);
x_land = x2(i-1) + (x2(i)-x2(i-1))*y2(i-1)/(y2(i-1)-y2(i));
x2 = [x2(1:i-1); x_land];
y2 = [y2(1:i-1); 0];

% --- 4. PLOT ---
plot(x1, y1, 'r--', x2, y2, 'g-', 'LineWidth', 2)
legend('No air', 'With air')
xlabel('Distance (m)')
ylabel('Height (m)')
title('Ball path: air makes a big difference')
grid on
axis equal

fprintf('Range with no air: %.1f m\n', max(x1))
fprintf('Range with air: %.1f m\n', x2(end))

Day 3: Fill in the blanks
clear all
clc

% --- 1. SETTINGS ---
v0    = 30;
angle = 45;
g     = 9.81;

m   = 2;
r   = 0.05;
Cd  = 0.47;
rho = 1.225;
A = pi*r^2;                % BLANK 1: front area of a circle (hint: pi and r squared)
c = 0.5*rho*Cd*A/m;                % BLANK 2: air push (hint: 0.5 times rho, Cd, A, divided by m)

% --- 2. NO AIR ---
t_total = 2*v0*sind(angle)/g;
t  = linspace(0, t_total, 100);
x1 = v0*cosd(angle)*t;               % BLANK 3: how far (hint: v0 times cosd of angle, times t)
y1 = v0*sind(angle)*t - 0.5*g*t.^2;

% --- 3. WITH AIR ---
s0  = [0; 0; v0*cosd(angle); v0*sind(angle)];
rhs = @(t,s) [s(3); s(4); -c*norm(s(3:4))*s(3); -g - c*norm(s(3:4))*s(4)];
[t2, S] = ode45(rhs, [0 10], s0);     % BLANK 4: the solver (hint: ode and two numbers)
x2 = S(:,1);
y2 = S(:,2);

i = find(y2 < 0, 1);
x_land = x2(i-1) + (x2(i)-x2(i-1))*y2(i-1)/(y2(i-1)-y2(i));
x2 = [x2(1:i-1); x_land];
y2 = [y2(1:i-1); 0];

% --- 4. PLOT ---
plot(x1, y1, 'b--', x2, y2, 'r-', 'LineWidth', 2)
legend('No air', 'With air')
xlabel('Distance (m)')
ylabel('Height (m)')
title('Ball path: air makes a big difference')
grid on              % BLANK 5: turn the grid on (hint: two letters)
axis equal

fprintf('Range with no air: %.1f m\n', max(x1))
fprintf('Range with air: %.1f m\n', x2(end))


Day 4 : Slider

0.5
m = ans;

v0 = 30;  angle = 45;  g = 9.81;
r = 0.05; Cd = 0.47; rho = 1.225;
A = pi*r^2;
c = 0.5*rho*Cd*A/m;      % m comes from the slider

% no air
t_total = 2*v0*sind(angle)/g;
t = linspace(0, t_total, 200);
x1 = v0*cosd(angle)*t;
y1 = v0*sind(angle)*t - 0.5*g*t.^2;

% with air
rhs = @(t,s) [s(3); s(4); -c*hypot(s(3),s(4))*s(3); -g - c*hypot(s(3),s(4))*s(4)];
s0 = [0; 0; v0*cosd(angle); v0*sind(angle)];
[t2, S] = ode45(rhs, [0 10], s0);
x2 = S(:,1);  y2 = S(:,2);

% cut the path at the ground
i = find(y2 < 0, 1);
x_land = x2(i-1) + (x2(i)-x2(i-1))*y2(i-1)/(y2(i-1)-y2(i));
x2 = [x2(1:i-1); x_land];
y2 = [y2(1:i-1); 0];

% plot
plot(x1, y1, 'b--', x2, y2, 'r-', 'LineWidth', 2)
grid on
axis([0 100 0 30])
xlabel('Distance (m)'), ylabel('Height (m)')
legend('No air', 'With air')
title(sprintf('Mass = %.1f kg   Range = %.1f m', m, x2(end)))


Day_5
%% Ball Throw with Air Drag
% Compares a ball thrown with and without air, for different masses.
clear; clc; close all;

% --- 1. SETTINGS ---
v0 = 30;  angle = 45;  g = 9.81;     % speed (m/s), angle (deg), gravity
r = 0.05; Cd = 0.47; rho = 1.225;    % radius, drag number, air density
A = pi*r^2;                          % front area of the ball
masses = [0.5 2 5];                  % ball masses to compare (kg)

% --- 2. NO AIR ---
t_total = 2*v0*sind(angle)/g;
t = linspace(0, t_total, 200);
x1 = v0*cosd(angle)*t;
y1 = v0*sind(angle)*t - 0.5*g*t.^2;

figure; hold on
plot(x1, y1, 'k--', 'LineWidth', 2)
names = {'No air'};
fprintf('No air: range = %.1f m\n', max(x1));

% --- 3. WITH AIR, for each mass ---
colors = {'r', 'b', 'g'};
for k = 1:length(masses)
    m = masses(k);
    c = 0.5*rho*Cd*A/m;
    rhs = @(t,s) [s(3); s(4); -c*hypot(s(3),s(4))*s(3); -g - c*hypot(s(3),s(4))*s(4)];
    s0 = [0; 0; v0*cosd(angle); v0*sind(angle)];
    [t2, S] = ode45(rhs, [0 10], s0);
    x2 = S(:,1);  y2 = S(:,2);

    % cut the path at the ground
    i = find(y2 < 0, 1);
    x_land = x2(i-1) + (x2(i)-x2(i-1))*y2(i-1)/(y2(i-1)-y2(i));
    x2 = [x2(1:i-1); x_land];
    y2 = [y2(1:i-1); 0];

    plot(x2, y2, colors{k}, 'LineWidth', 2)
    names{end+1} = sprintf('Air, m = %.1f kg', m);
    fprintf('Mass %.1f kg: range = %.1f m\n', m, x2(end));
end

% --- 4. PLOT ---
grid on
axis([0 100 0 30])
xlabel('Distance (m)'), ylabel('Height (m)')
legend(names)
title('Ball throw with air drag')
