%% Questao 01
disp('Questao 1:')
syms x; % Variavel simbolo para vermos os polinomios de Hermite

%% Letra (a)
x_a = [8.3,8.6];
fx_a = [17.56492, 18.50515];
dfx_a = [3.116256, 3.151762];

% Construçao da tabela de diferenças divididas (forma de Newton)
tabela = dif_div(x_a, [fx_a;dfx_a]);

% Calcular os coeficentes do polinomio de Hermite
coefs = tabela(1,:);

% Montar o polinomio de Hermite
pol_a = polinomio_Hermite(x,x_a,coefs);

disp('(a) Polinomio de Hermite:');
disp(pol_a);

%% Letra (b)
x_b = [0.8,1.0];
fx_b = [0.22363362,0.65809197];
dfx_b = [2.1691753,2.0466965];

% Construçao da tabela de diferenças divididas (Newton)
tabela = dif_div(x_b, [fx_b;dfx_b]);

% Calcular os coeficentes do polinomio de Hermite
coefs = tabela(1,:);

% Montar o polinomio de Hermite
pol_b = polinomio_Hermite(x,x_b,coefs);

disp('(b) Polinomio de Hermite:');
disp(pol_b);

%% Letra (c)
x_c = [-0.5,-0.25,0];
fx_c = [-0.0247500,0.3349375,1.1010000];
dfx_c = [0.7510000,2.1890000,4.0020000];

% Construçao da tabela de diferenças divididas (Newtoon)
tabela = dif_div(x_c, [fx_c;dfx_c]);

% Calcular os coeficentes do polinomio de Hermite
coefs = tabela(1,:);

% Montar o polinomio de Hermite
pol_c = polinomio_Hermite(x,x_c,coefs);

disp('(c) Polinomio de Hermite:');
disp(pol_c);

%% Letra (d)
x_d = [0.1,0.2,0.3,0.4];
fx_d = [-0.62049958,-0.28398668,0.00660095,0.24842440];
dfx_d = [3.58502082,3.14033271,2.66668043,2.16529366];

% Construçao da tabela de diferenças divididas(Newton)
tabela = dif_div(x_d, [fx_d;dfx_d]);

% Calcular os coeficentes do polinomio de Hermite
coefs = tabela(1,:);

% Montar o polinomio de Hermite
pol_d = polinomio_Hermite(x,x_d,coefs);

disp('(d) Polinomio de Hermite:');
disp(pol_d);

%% Questao 02
disp('Questao 02:')

%% Letra (a)
f_a = @(x) x*log(x); % Funçao dos dados de (a)

x_aprox = 8.4; % Ponto de aproximaçao dado

% Avaliar o polinomio de Hermite obtido na questao 01 no ponto de aproximaçao
Hermite_aprox = double(subs(pol_a,x_aprox));

% Avaliar a funçao dada no ponto de aproximaçao
valor_func = f_a(x_aprox);

% Calculando o erro absoluto
Erro = abs(valor_func - Hermite_aprox);

disp('Re: Letra (a)');
disp(['O valor da aproximaçao de Hermite no ponto de aprox. dado eh igual a:', num2str(Hermite_aprox)]);
disp(['O valor da funçao f(x) dada no ponto de aprox. dado eh igual a:',num2str(valor_func)]);
disp(['O erro absoluto eh igual a:', num2str(Erro)])
disp(' ');

%% Letra (b)
f_b = @(x) sin(exp(x) - 2); % Funçao dos dados de (b)

x_aprox = 0.9; % Ponto de aproximaçao dado

% Avaliar o polinomio de Hermite obtido na questao 01 no ponto de aproximaçao
Hermite_aprox = double(subs(pol_b,x_aprox));

% Avaliar a funçao dada no ponto de aproximaçao
valor_func = f_b(x_aprox);

% Calculando o erro absoluto
Erro = abs(valor_func - Hermite_aprox);

disp('Re: Letra (b)');
disp(['O valor da aproximaçao de Hermite no ponto de aprox. dado eh igual a: ', num2str(Hermite_aprox)]);
disp(['O valor da funçao f(x) dada no ponto de aprox. dado eh igual a:',num2str(valor_func)]);
disp(['O erro absoluto eh igual a:', num2str(Erro)]);
disp(' ');

%% Letra (c)
f_c = @(x) x^3 + 4.001*x^2 + 4.002*x + 1.101; % Funçao dos dados de (c)

x_aprox = -1/3; % Ponto de aproximaçao dado

% Avaliar o polinomio de Hermite obtido na questao 01 no ponto de aproximaçao
Hermite_aprox = double(subs(pol_c,x_aprox));

% Avaliar a funçao dada no ponto de aproximaçao
valor_func = f_c(x_aprox);

% Calculando o erro absoluto
Erro = abs(valor_func - Hermite_aprox);

disp('Re: Letra (c)');
disp(['O valor da aproximaçao de Hermite no ponto de aprox. dado eh igual a: ', num2str(Hermite_aprox)]);
disp(['O valor da funçao f(x) dada no ponto de aprox. dado eh igual a:',num2str(valor_func)]);
disp(['O erro absoluto eh igual a:', num2str(Erro)]);
disp(' ');

%% Letra (d)
f_d = @(x) x * cos(x) - 2 * x^2 + 3 * x - 1; % Funçao dos dados de (d)

x_aprox = 0.25; % Ponto de aproximaçao dado

% Avaliar o polinomio de Hermite obtido na questao 01 no ponto de aproximaçao
Hermite_aprox = double(subs(pol_d,x_aprox));

% Avaliar a funçao dada no ponto de aproximaçao
valor_func = f_d(x_aprox);

% Calculando o erro absoluto
Erro = abs(valor_func - Hermite_aprox);

disp('Re: Letra (d)');
disp(['O valor da aproximaçao de Hermite no ponto de aprox. dado eh igual a: ', num2str(Hermite_aprox)]);
disp(['O valor da funçao f(x) dada no ponto de aprox. dado eh igual a:',num2str(valor_func)]);
disp(['O erro absoluto eh igual a:', num2str(Erro)]);
disp(' ');






%% Questao 03
disp('Questao 03:');

%% Letra (a)
y = [0.30,0.32,0.35];
sen_val = [0.29552, 0.31457, 0.34290];
cos_val = [0.95534, 0.94924, 0.93937];

x_aprox = 0.34; % Ponto de aprox. dado

% Mesmo algoritmo que a primeira questao
tabela = dif_div(y,[sen_val;cos_val]);
coefs = tabela(1,:);

% Calcular o polinomio de Hermite
polinom_Hermite = polinomio_Hermite(x,y,coefs);

Hermite_aprox = double(subs(polinom_Hermite, x_aprox)); % Valor do polinomio de Hermite no ponto de aprox.

disp('Re: Letra (a)');
disp(['Aproximação de Hermite para sin(0.34): ', num2str(Hermite_aprox)]);
disp('O polinomio de Hermite requerido foi:');
disp(polinom_Hermite);

%% Letra (b)
f1_x = @(x)sin(x);
valor_func = f1_x(x_aprox);

Erro = abs(valor_func - Hermite_aprox); % Erro absoluto

n =  2 * length(y) -1;

% Calcular a derivada de ordem (2n+2) do polinômio de Hermite
ordem_derivada = 2* n + 2;
derivada_2n_2_polinomio = diff(f1_x, x, ordem_derivada);

% Avaliar a derivada no ponto de interesse
derivada_2n_2_valor = double(subs(derivada_2n_2_polinomio, x_aprox));

% Calcular o produto de termos quadráticos (x - xi)^2
termos_quadraticos = prod((x_aprox - y).^2);

% Estimativa de erro usando o teorema do erro de Hermite
Erro_lim = abs(derivada_2n_2_valor / factorial(ordem_derivada)) * termos_quadraticos;

% Para comparação dos Erros
razao_erro = Erro / Erro_lim;

disp('Re: Letra (b)')
disp(['Aproximação de Hermite em x = 0.34: ', num2str(Hermite_aprox)]);
disp(['Valor real de sin(0.34): ', num2str(valor_func)]);
disp(['Erro atual: ', num2str(Erro)]);
disp(['Limite de erro estimado: ', num2str(Erro_lim)]);
disp(['Razão: Erro Absoluto / Estimativa do Erro: ', num2str(razao_erro)]);
disp(' ');

%% Letra (c)
y = [0.30,0.32,0.33,0.35];
sen_val = [0.29552, 0.31457,0.32404, 0.34290];
cos_val= [0.95534, 0.94924,0.94604, 0.93937];

tabela = dif_div(y,[sen_val;cos_val]);
coefs = tabela(1,:);
polinom_Hermite = polinomio_Hermite(x,y,coefs);

x_aprox = 0.34;
Hermite_aprox = double(subs(polinom_Hermite, x_aprox));

valor_func = sin(x_aprox);
Erro = abs(valor_func - Hermite_aprox);

n =  2 * length(y) -1;

% Calcular a derivada de ordem (2n+2) do polinômio de Hermite
ordem_derivada = 2* n + 2;
derivada_2n_2_polinomio = diff(f1_x, x, ordem_derivada);

% Avaliar a derivada no ponto de interesse
derivada_2n_2_valor = double(subs(derivada_2n_2_polinomio, x_aprox));

% Calcular o produto de termos quadráticos (x - xi)^2
termos_quadraticos = prod((x_aprox - y).^2);

% Estimativa de erro usando o teorema do erro de Hermite
Erro_lim = abs(derivada_2n_2_valor / factorial(ordem_derivada)) * termos_quadraticos;

razao_erro = Erro / Erro_lim;

disp('Re: Letra (c)')
disp(['Aproximação de Hermite em x = 0.34: ', num2str(Hermite_aprox)]);
disp(['Valor real de sin(0.34): ', num2str(valor_func)]);
disp(['Erro atual: ', num2str(Erro)]);
disp(['Limite de erro estimado: ', num2str(Erro_lim)]);
disp(['Razão: Erro Absoluto / Estimativa do Erro: ', num2str(razao_erro)]);
disp('O polinomio de Hermite obtidos pelos dados: ');
disp(polinom_Hermite);

%% Questao 04
disp('Questao 04:')
f_x = @(x) 3.*x.*exp(x) - exp(2.*x);
df_x = @(x) 3.*exp(x) + 3.*x.*exp(x) - 2.*exp(2.*x);

%% Letra (a)
x0 = 1;
x1 = 1.05;
x_aprox = 1.03;

% O mesmo algoritmo das questoes anteriores
y = [x0,x1];
fx = f_x(y);
dfx = [df_x(x0), df_x(x1)];

% Criaçao da tabela de diferenças divididas
tabela = dif_div(y,[fx;dfx]);
coefs = tabela(1,:);

% Montando o polinomio de Hermite
polinom_Hermite = polinomio_Hermite(x,y,coefs);

% Avaliando a aproximacao pelo polinomio de Hermite
Hermite_aprox = double(subs(polinom_Hermite, x_aprox));

% Avaliando o valor da funçao no ponto de aproximaçao
valor_func = f_x(x_aprox);

% Calculando o erro
Erro = abs(valor_func - Hermite_aprox);

n =  2 * length(y) -1;

% Calcular a derivada de ordem (2n+2) do polinômio de Hermite
ordem_derivada = 2* n + 2;
derivada_2n_2_polinomio = diff(f_x, x, ordem_derivada);

% Avaliar a derivada no ponto de interesse
derivada_2n_2_valor = double(subs(derivada_2n_2_polinomio, x_aprox));

% Calcular o produto de termos quadráticos (x - xi)^2
termos_quadraticos = prod((x_aprox - y).^2);

% Estimativa de erro usando o teorema do erro de Hermite
Erro_lim = abs(derivada_2n_2_valor / factorial(ordem_derivada)) * termos_quadraticos;

razao_erro = Erro / Erro_lim;

disp('Re: Letra (a)');
disp(['Aproximação de Hermite em x = 1.03: ', num2str(Hermite_aprox)]);
disp(['Valor real de f(1.03): ', num2str(valor_func)]);
disp(['Erro atual: ', num2str(Erro)]);
disp(['Limite de erro estimado: ', num2str(Erro_lim)]);
disp(['Razão: Erro Absoluto / Estimativa do Erro: ', num2str(razao_erro)]);
disp('O polinomio de Hermite pedido:');
disp(polinom_Hermite);

%% Letra (b)
x0 = 1;
x1 = 1.05;
x2 = 1.07;
y = [x0, x1, x2];

% Mesmo algoritmo que a letra (a) acima
fx = f_x(y);
dfx = [df_x(x0), df_x(x1), df_x(x2)];

tabela = dif_div(y,[fx;dfx]);
coefs = tabela(1,:);
polinom_Hermite = polinomio_Hermite(x,y,coefs);

Hermite_aprox = double(subs(polinom_Hermite, x_aprox));
valor_func = f_x(x_aprox);

Erro = abs(valor_func - Hermite_aprox);

n =  2 * length(y) -1;

% Calcular a derivada de ordem (2n+2) do polinômio de Hermite
ordem_derivada = 2* n + 2;
derivada_2n_2_polinomio = diff(f_x, x, ordem_derivada);

% Avaliar a derivada no ponto de interesse
derivada_2n_2_valor = double(subs(derivada_2n_2_polinomio, x_aprox));

% Calcular o produto de termos quadráticos (x - xi)^2
termos_quadraticos = prod((x_aprox - y).^2);

% Estimativa de erro usando o teorema do erro de Hermite
Erro_lim = abs(derivada_2n_2_valor / factorial(ordem_derivada)) * termos_quadraticos;

razao_erro = Erro / Erro_lim;

disp('Re: Letra (b)');
disp(['Aproximação de Hermite em x = 1.03: ', num2str(Hermite_aprox)]);
disp(['Valor real de f(1.03): ', num2str(valor_func)]);
disp(['Erro atual: ', num2str(Erro)]);
disp(['Limite de erro estimado: ', num2str(Erro_lim)]);
disp(['Razão: Erro Absoluto / Estimativa do Erro: ', num2str(razao_erro)]);
disp(['O polinomio de Hermite pedido:']);
disp(polinom_Hermite);