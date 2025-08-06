function T = dif_div(x, y)
    % x: pontos absissas de entrada
    % y: pontos ordenadas de entrada(funcao e derivada)
    n = length(x);
    T = zeros(n,n); % tabela
    T(:,1) = y(1,:);
    
     for j = 2:n
         for i = 1:n-j+1
             T(i,j) = (T(i+1,j-1)-T(i,j-1)) / (x(i+j-1)-x(i));
         end
     end

end