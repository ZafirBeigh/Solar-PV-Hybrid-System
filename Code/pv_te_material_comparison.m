% Parameters from the paper
Ps = 1000;     % Solar radiation (W/m^2)
tau = 0.95;    % Transmissivity
alpha = 0.9;   % Absorptivity
eps_PV = 0.88; % Emissivity of PV cell
A_PV = 16e-4;  % PV cell area (m^2)
A_TE = 1.96e-6;% TE element area (m^2)
l_TE = 8e-3;   % TE element length (m)
N = 31;        % Number of TE elements
u_w = 1;       % Wind speed (m/s)

% Thermoelectric properties
S = 200e-6;    % Seebeck coefficient (V/K)
rho = 1e-5;    % Electrical resistivity (Ohm*m)
kappa = 1.5;   % Thermal conductivity (W/mK)
Z = S^2 / (rho * kappa); % Figure of merit (K^-1)

% PV cell properties from the paper
PV_materials = {'a-Si', 'Mono-Si', 'CdTe'};
eta_PV_298K = [0.102, 0.256, 0.21];   % Efficiency at 298K
beta = [0.13, 0.41, 0.21];            % Temperature coefficient (K^-1)

% Temperature difference range
Delta_T = linspace(0, 120, 100);

% Calculation of efficiencies
for i = 1:length(PV_materials)
    % PV cell efficiency degradation
    eta_PV = eta_PV_298K(i) - beta(i) .* Delta_T;
    
    % Thermoelectric efficiency
    eta_TE = (S^2 .* Delta_T) ./ (rho * kappa * (1 + Z .* Delta_T));
    
    % Hybrid efficiency calculation (following paper's equations)
    % Equation (12): Power output of hybrid system
    P_PV = Ps * A_PV * eta_PV;
    P_TE = (S^2 * N * A_TE .* Delta_T.^2) ./ (2 * l_TE * rho);
    P_PVTE = P_PV + P_TE;
    
    % Equation (13): Hybrid efficiency
    eta_PVTE = P_PVTE ./ (Ps * A_PV);
    
    % Plotting
    figure;
    yyaxis left
    plot(Delta_T, eta_PV * 100, 'LineWidth', 2);
    hold on
    plot(Delta_T, eta_TE * 100, 'LineWidth', 2);
    plot(Delta_T, eta_PVTE * 100, 'LineWidth', 2);
    xlabel('Temperature Difference (K)');
    ylabel('Efficiency (%)');
    title([PV_materials{i}, ' PV-TE Hybrid System']);
    
    yyaxis right
    plot(Delta_T, P_PVTE, 'LineWidth', 2);
    ylabel('Power Output (W)');
    
    legend('PV Efficiency', 'TE Efficiency', 'Hybrid Efficiency', 'Hybrid Power Output');
    grid on
end