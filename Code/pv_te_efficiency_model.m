clc; clear; close all;

% Given parameters (for a-Si)
Ps = 1000; % Solar irradiance (W/m^2)
tau = 0.95; % Transmittance
alpha = 0.9; % Absorptance
epsilon_PV = 0.88; % Emissivity of PV
A_PV = 16e-4; % PV area (m^2)
A_TE = 1.96e-6; % TE area (m^2)
l_TE = 8e-3; % TE leg length (m)
N = 31; % Number of TE pairs
uw = 1; % Wind speed (m/s)

% TE Material Properties (for a-Si)
S = 200e-6; % Seebeck coefficient (V/K)
rho = 1e-5; % Electrical resistivity (Ohm*m)
k = 1.5; % Thermal conductivity (W/mK)
Z = 2.66e-3; % Figure of merit (1/K)
PF = 4e-3; % Power factor (W/m*K^2)

% Temperature difference range
dT = linspace(0, 24, 20); % K

% Efficiency calculations
eta_TE = (Z ./ (4 * (1 + Z .* (300 + dT/2)) )) .* dT * 100; % TE efficiency (%)
eta_PV = 10.2 - 0.01 * dT; % Estimated PV efficiency decrease with dT (%)
eta_PVTE = eta_PV + eta_TE; % Hybrid efficiency (%)

% Plotting
figure;
yyaxis left
plot(dT, eta_PVTE, 'ro-', 'LineWidth', 1.5, 'MarkerSize', 5); hold on;
plot(dT, eta_PV, 'g^-', 'LineWidth', 1.5, 'MarkerSize', 5);
ylabel('\eta_{PVTE}, \eta_{PV} (%)');
ylim([9.5 10.7]);

yyaxis right
plot(dT, eta_TE, 'b>-', 'LineWidth', 1.5, 'MarkerSize', 5);
ylabel('\eta_{TE} (%)');
ylim([0 1.2]);

xlabel('\DeltaT (K)');
legend('\eta_{PVTE}', '\eta_{PV}', '\eta_{TE}', 'Location', 'NorthWest');
grid on;
