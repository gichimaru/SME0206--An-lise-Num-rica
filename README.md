# Projetos de Análise Numérica (SME0206 - ICMC/USP)

Este repositório agrupa dois trabalhos desenvolvidos para a disciplina de Análise Numérica (SME0206), ministrada pelo Prof. José Alberto Cuminato no Instituto de Ciências Matemáticas e de Computação (ICMC) da Universidade de São Paulo (USP).

**Autor:**
* Luís Roberto Piva (Nº USP: 13687727)

---

## Projeto 1: Estudo da Equação de Van der Pol com Runge-Kutta

Este projeto foca na resolução numérica da Equação Diferencial Ordinária (EDO) de Van der Pol, um modelo clássico para descrever oscilações autossustentadas. O objetivo é analisar a dinâmica de ordem e caos do sistema através de um método numérico robusto.

### Descrição

A equação de Van der Pol é uma EDO não linear de segunda ordem:

$$ \frac{d^{2}x}{dt^{2}}-\mu(1-x^{2})\frac{dx}{dt}+x=0 $$

Para a resolução, a equação foi primeiramente convertida em um sistema de duas EDOs de primeira ordem. A solução numérica foi então obtida utilizando o **Método de Runge-Kutta de 4ª Ordem**, implementado em MATLAB.

### Análises Realizadas

O estudo foi dividido em duas partes principais:
1.  **Visualização das Soluções:** Geração das curvas de $x(t)$ (posição) e $\frac{dx}{dt}(t)$ (velocidade) para visualizar o comportamento do sistema sob condições iniciais específicas.
2.  **Análise de Oscilações:** Para um segundo conjunto de parâmetros, e considerando o comportamento do sistema para $t > 60s$, foram realizadas as seguintes análises:
    * Cálculo dos **zeros** da função $x(t)$ para identificar os pontos de cruzamento com o eixo.
    * Determinação dos **períodos** de oscilação, medindo o tempo entre zeros consecutivos.
    * Cálculo das **amplitudes** de oscilação, correspondentes à variação máxima da variável em cada ciclo.
    * Aproximação do valor de $x(100)$ através de interpolação linear dos resultados obtidos.
    * Comparação dos resultados ao variar o número de passos da simulação (N=250 e N=500) para observar o impacto na precisão.

---

## Projeto 2: Interpolação de Hermite e Análise de Erros

Este projeto explora a **Interpolação de Hermite**, uma técnica poderosa que aproxima uma função utilizando não apenas seus valores, mas também os valores de suas derivadas em pontos conhecidos.

### Descrição

Diferente de outras formas de interpolação, a de Hermite constrói um polinômio que possui a mesma "suavidade" (taxa de variação) da função original nos pontos de dados, resultando em aproximações mais precisas.

A metodologia consistiu em implementar em MATLAB um algoritmo para construir o polinômio interpolador de Hermite utilizando a **Forma de Newton com a tabela de diferenças divididas**, adaptada para incluir os valores das derivadas.

### Análises Realizadas

O trabalho foi estruturado em torno da construção e análise de polinômios de Hermite:
* **Construção de Polinômios:** Geração de polinômios interpoladores para diversos conjuntos de dados, cada um com valores de $x$, $f(x)$ e $f'(x)$.
* **Cálculo de Aproximações e Erro Absoluto:** Utilização dos polinômios construídos para aproximar valores da função em pontos específicos (ex: aproximar $f(8.4)$) e cálculo do erro absoluto comparando com o valor real da função.
* **Análise do Limite de Erro:**
    * Cálculo do **limite teórico do erro** para a interpolação de Hermite, dado pela fórmula:
        $$ |E(x)|\le\frac{f^{(2n+2)}(c)}{(2n+2)!}\prod_{i=0}^{n}(x-x_{i})^{2} $$

    * Comparação do erro absoluto (real) com o limite de erro estimado (teórico).
    * Análise do efeito da adição de mais pontos de interpolação na precisão da aproximação e no erro.
 
## Licença

Estes projetos são trabalhos acadêmicos e estão disponíveis para fins educacionais. Sinta-se à vontade para explorar o código e os conceitos implementados.
