function p = polinomio_Hermite(x,x_val,coefs)
    % x: variavel simbolo
    % x_val: pontos de entrada

    n = length(x_val);
    p = sym(coefs(1));
    term_prod = 1; % termo do produto

    for j = 2:n
        term_prod = term_prod * (x - x_val(j-1));
        p = p + coefs(j) * term_prod;
    end
    
end