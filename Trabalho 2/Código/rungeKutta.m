function [t_values, x_values, dx_values] = rungeKutta(mu, tspan, x0, dx0, n)
    % mu: um parametro para montar a funçao
    % tspan: intervalo de tempo utilizado
    % x0,dx0: as condiçoes iniciais dadas
    % n: quantidade de passos no intervalo de tempo

    % Definindo as funções que formam o sistema de EDOs
    f1 = @(t, x, dx) dx;
    f2 = @(t, x, dx) -x + mu*(1 - x^2)*dx;
    
    % Intervalo de tempo particionado
    h = (tspan(2) - tspan(1)) / n;
    
    % Vetores para os resultados
    t_values = zeros(1, n+1);
    x_values = zeros(1, n+1);
    dx_values = zeros(1, n+1);
    
    % Condições iniciais
    t_values(1) = tspan(1);
    x_values(1) = x0;
    dx_values(1) = dx0;

    % Método de Runge-Kutta de 4ª ordem
    for i = 1:n
        t = tspan(1) + i * h;
        k1 = h * f1(t, x_values(i), dx_values(i));
        l1 = h * f2(t, x_values(i), dx_values(i));

        k2 = h * f1(t + h/2, x_values(i) + k1/2, dx_values(i) + l1/2);
        l2 = h * f2(t + h/2, x_values(i) + k1/2, dx_values(i) + l1/2);

        k3 = h * f1(t + h/2, x_values(i) + k2/2, dx_values(i) + l2/2);
        l3 = h * f2(t + h/2, x_values(i) + k2/2, dx_values(i) + l2/2);

        k4 = h * f1(t + h, x_values(i) + k3, dx_values(i) + l3);
        l4 = h * f2(t + h, x_values(i) + k3, dx_values(i) + l3);

        x_values(i+1) = x_values(i) + (k1 + 2*k2 + 2*k3 + k4)/6;
        dx_values(i+1) = dx_values(i) + (l1 + 2*l2 + 2*l3 + l4)/6;

        % Armazenar os resultados
        t_values(i+1) = t + h;
    end
end