% --- 2DOF Single Leg Inverse Kinematics Simulation ---
% Based on Heliyon 4 (2018) e01053 modeling

% 1. Physical Parameters (Lengths in cm)
a1 = 5.5;  % Length of the thigh (link 1) [cite: 247]
a2 = 9.0;  % Length of the shank/leg (link 2) [cite: 247]

% 2. Target Foot Position (Target coordinates relative to hip origin)
% Define where you want the foot to be in 3D space
x_target = 8.0; 
y_target = 6.0; 
z_target = -10.0; % Note: z is often negative for feet below the hip [cite: 379]

% 3. Inverse Kinematics Calculations
% Step A: Calculate Hip Joint Angle (t1) - Yaw rotation [cite: 175]
% atan2 is used to handle all quadrants correctly
t1_rad = atan2(y_target, x_target);

% Step B: Calculate Knee Joint Angle (t2) - Pitch rotation [cite: 176]
% Horizontal distance in the X-Y plane
horizontal_dist = sqrt(x_target^2 + y_target^2);

% Calculate the angle based on the vertical offset and reach [cite: 176]
t2_rad = atan2(z_target, (horizontal_dist - a1));

% 4. Convert results to Degrees for readability
t1_deg = rad2deg(t1_rad);
t2_deg = rad2deg(t2_rad);

% 5. Display Results
fprintf('--- Simulation Results ---\n');
fprintf('Target Coordinates: (%.2f, %.2f, %.2f)\n', x_target, y_target, z_target);
fprintf('Required Hip Angle (t1): %.2f degrees\n', t1_deg);
fprintf('Required Knee Angle (t2): %.2f degrees\n', t2_deg);

% 6. Simple Visual Verification (Plotting the leg structure)
% Joint coordinates
origin = [0, 0, 0];
knee_pos = [a1*cos(t1_rad), a1*sin(t1_rad), 0];
foot_pos = [x_target, y_target, z_target];

% Plotting
figure;
plot3([origin(1) knee_pos(1)], [origin(2) knee_pos(2)], [origin(3) knee_pos(3)], 'r-o', 'LineWidth', 2); hold on;
plot3([knee_pos(1) foot_pos(1)], [knee_pos(2) foot_pos(2)], [knee_pos(3) foot_pos(3)], 'b-o', 'LineWidth', 2);
grid on; axis equal;
xlabel('X (cm)'); ylabel('Y (cm)'); zlabel('Z (cm)');
title('2DOF Leg Configuration Simulation');
legend('Thigh (a1)', 'Shank (a2)');