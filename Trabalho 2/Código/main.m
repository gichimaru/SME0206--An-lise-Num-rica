%% Questao 01

% Parâmetros dados pelo problema
mu = 1.5;
tspan = [0 20]; % Intervalo de tempo

% Condicoes iniciais
x0 = 1.0; 
dx0 = 1.2;

N = 1000; % Numero de passos

[t_values, x_values, dx_values] = rungeKutta(mu, tspan, x0, dx0, N);

% Plotar os resultados (c)
figure;
plot(t_values, x_values, 'r', 'LineWidth', 2, 'DisplayName', 'x(t)');
hold on;
plot(t_values, dx_values, 'b', 'LineWidth', 2, 'DisplayName', 'dx/dt(t)');
hold off;

legend('show','FontSize', 16);
xlabel('Tempo');
ylabel('Valores');
title('Curvas de x(t) e dx/dt(t) usando o Método de Runge-Kutta');
grid on;

%% Questao 02
mu = 1/4;
tspan = [60 120];
x0 = 0;
dx0 = 1/20;

% Para N=250, temos:
N = 250;
% Aproximaçao do PVI da equacao de Van der Pol, com N=250:
[t_values, x_values, dx_values] = rungeKutta(mu, tspan, x0, dx0, N);

% Plotar as oscilações de x(t)
figure;
plot(t_values, x_values);
title('Gráfico de x(t)');
xlabel('t');
ylabel('x(t)');
grid on;

%% Letra (a)

% Encontrar zeros da função x(t)
zero_indices = find(diff(sign(x_values)) ~= 0);

% Exibir os valores de t nos quais x(t) é zero
zero_times = t_values(zero_indices);
disp('Zeros da função x(t) ocorrem nos seguintes valores de t:');
disp(zero_times);

% Plotar a função x(t) e marcar os zeros
figure;
plot(t_values, x_values);
hold on;
scatter(zero_times, zeros(size(zero_times)), 'r', 'filled');
title('Gráfico de x(t) com Zeros Marcados');
xlabel('t');
ylabel('x(t)');
legend('x(t)', 'Zeros','FontSize', 16);
grid on;
hold off;

%% Letra (b)

% Calcular os intervalos entre zeros consecutivos para obter os períodos
periods = diff(t_values(zero_indices));
disp('Períodos de oscilação de x(t):');
disp(periods);

% Plotar as oscilações de x(t)
figure;
plot(t_values, x_values);
hold on;

% Marcar os zeros da função x(t)
scatter(t_values(zero_indices), zeros(size(zero_indices)), 'r', 'filled');

% Adicionar linhas verticais nos zeros para visualizar melhor os períodos
for i = 1:length(zero_indices)
    line([t_values(zero_indices(i)), t_values(zero_indices(i))], ylim, ...
        'LineStyle', '--', 'Color', 'k');
end

title('Gráfico de Oscilações de x(t) com Períodos Marcados');
xlabel('t');
ylabel('x(t)');
legend('x(t)', 'Zeros');
grid on;
hold off;

%% Letra (c)

% Calcular a amplitude das oscilações
amplitudes = zeros(size(zero_indices));

for i = 1:length(zero_indices)
    start_index = zero_indices(i);
    
    % Verificar se há um próximo zero
    if i < length(zero_indices)
        end_index = zero_indices(i+1)-1; % Último ponto antes do próximo zero
    else
        % Se não houver próximo zero, use o último ponto disponível
        end_index = length(x_values);
    end

    % Encontrar a amplitude como a diferença entre o máximo e o mínimo em cada período
    amplitudes(i) = max(x_values(start_index:end_index)) - min(x_values(start_index:end_index));
end

disp('Amplitudes das oscilações:');
disp(amplitudes);

% Plotar as oscilações de x(t) com os zeros e suas amplitudes
figure;
plot(t_values, x_values);
hold on;

scatter(t_values(zero_indices), zeros(size(zero_indices)), 'r', 'filled');
scatter(t_values(zero_indices), x_values(zero_indices), 50, amplitudes, 'filled', 'MarkerEdgeColor', 'b');

title('Gráfico de Oscilações de x(t) com suas Amplitudes');
xlabel('t');
ylabel('x(t)');
legend('x(t)', 'Zeros', 'Amplitudes','Fontsize',16);
colorbar; % Adicionar barra de cor para as amplitudes
grid on;
hold off;

%% Letra (d)

% Interpolar para obter o valor aproximado de x(100)
t_interp = 100;
x_interp = interp1(t_values, x_values, t_interp, 'linear'); % poderiamos usar a 'spline' para calcular este ponto tambem, mais precisap

disp(['O valor aproximado de x(100) é: ' num2str(x_interp)]);

figure;
plot(t_values, x_values);
hold on;

scatter(t_interp, x_interp, 'r', 'filled');
text(t_interp, x_interp, [' x(100) = ' num2str(x_interp)], 'VerticalAlignment', ...
    'bottom', 'HorizontalAlignment', 'left', 'Color', 'r');

title('Gráfico de Oscilações de x(t) com Ponto x(100) Marcado');
xlabel('t');
ylabel('x(t)');
grid on;
hold off;
