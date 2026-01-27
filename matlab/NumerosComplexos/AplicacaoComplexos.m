clf; clc; hold on;
axis([-1.5 1.5 -1.7 1.5], 'equal', 'off');

% Base e haste
fill([-0.3 0.3 0.3 -0.3], [-1.5 -1.5 -1.7 -1.7], [0.5 0.5 0.5]);
plot([0 0], [-1.2 0], 'k-', 'LineWidth', 6);
plot(0, 0, 'ko', 'MarkerSize', 30, 'MarkerFaceColor', 'y');

cores = ['r'; 'b'; 'g'];

% Elipse como número complexo z = x + iy
t = linspace(0, 2*pi, 50);
z_elipse = 0.9 * cos(t) + 1i * 0.3 * sin(t); % cada ponto da elipse

for tempo = 1:100
    cla;

    % Redesenha base e haste
    fill([-0.3 0.3 0.3 -0.3], [-1.5 -1.5 -1.7 -1.7], [0.5 0.5 0.5]);
    plot([0 0], [-1.2 0], 'k-', 'LineWidth', 6);
    plot(0, 0, 'ko', 'MarkerSize', 30, 'MarkerFaceColor', 'y');

    for k = 1:3
        angulo = tempo * 0.1 + (k-1) * (2*pi/3);

        % Rotação usando número complexo: z * (cosθ + i·senθ)
        rot = cos(angulo) + 1i * sin(angulo);
        z_rot = z_elipse * rot;

        % Pega parte real (x) e imaginária (y)
        fill(real(z_rot), imag(z_rot), cores(k), 'EdgeColor', 'none');
    end

    pause(0.05);
end
