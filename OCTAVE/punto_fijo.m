% =========================================================
%  MÉTODO DE PUNTO FIJO
%  Encuentra la solución aproximada de f(x) = 0
%  reescrita como x = g(x)
%
%  ENTRADAS:
%    g       - función de iteración  x = g(x)  (function handle)
%    f       - función original       f(x) = 0  (function handle)
%    x0      - aproximación inicial
%    tol     - tolerancia para el error δ = |x_n - x_{n-1}|
%    maxIter - número máximo de iteraciones permitidas
%
%  SALIDAS:
%    xn      - solución aproximada
%    nIter   - número de iteraciones realizadas
%    fxn     - valor de f(xn)  (residuo)
%    delta   - error estimado |xn - x_{n-1}| en la última iteración
%    tabla   - matriz con el historial: [n, xn, f(xn), delta]
% =========================================================

function [xn, nIter, fxn, delta, tabla] = punto_fijo(g, f, x0, tol, maxIter)

  % --- Validación de argumentos ---
  if nargin < 5, maxIter = 100;  end
  if nargin < 4, tol     = 1e-6; end

  % --- Inicialización ---
  x_prev = x0;
  tabla  = [];          % historial de iteraciones
  delta  = Inf;

  fprintf('\n======================================================\n');
  fprintf('           MÉTODO DE PUNTO FIJO\n');
  fprintf('======================================================\n');
  fprintf('  x0      = %.10g\n', x0);
  fprintf('  Tol     = %.2e\n',  tol);
  fprintf('  maxIter = %d\n',    maxIter);
  fprintf('------------------------------------------------------\n');
  fprintf('  %4s  %18s  %14s  %14s\n', 'n', 'xn', 'f(xn)', 'delta');
  fprintf('------------------------------------------------------\n');

  for k = 1:maxIter

    xn    = g(x_prev);          % iteración de punto fijo
    fxn   = f(xn);              % residuo
    delta = abs(xn - x_prev);   % error estimado

    tabla = [tabla; k, xn, fxn, delta];

    fprintf('  %4d  %18.10g  %14.6e  %14.6e\n', k, xn, fxn, delta);

    % --- Criterio de parada ---
    if delta < tol
      nIter = k;
      fprintf('------------------------------------------------------\n');
      fprintf('  Convergencia alcanzada en %d iteraciones.\n', nIter);
      fprintf('======================================================\n\n');
      return
    end

    x_prev = xn;
  end

  % Si se agota el número máximo de iteraciones
  nIter = maxIter;
  fprintf('------------------------------------------------------\n');
  fprintf('  ADVERTENCIA: no convergió en %d iteraciones.\n', maxIter);
  fprintf('======================================================\n\n');

end


% =========================================================
%  BLOQUE DE EJEMPLO — ejecutar directamente este archivo
%  Problema: resolver  cos(x) - x = 0
%            reescrito como  x = cos(x)   →  g(x) = cos(x)
% =========================================================

% --- Definición de funciones ---
f = @(x) cos(x) - x;      % ecuación original
g = @(x) cos(x);           % función de iteración

% --- Parámetros de entrada ---
x0      = 0.5;             % punto inicial
tol     = 1e-8;            % tolerancia
maxIter = 100;             % iteraciones máximas

% --- Llamada al método ---
[xn, nIter, fxn, delta, tabla] = punto_fijo(g, f, x0, tol, maxIter);

% --- Resumen de resultados ---
fprintf('╔══════════════════════════════════════════╗\n');
fprintf('║         RESUMEN DE RESULTADOS            ║\n');
fprintf('╠══════════════════════════════════════════╣\n');
fprintf('║  Solución aproximada  xn  = %.10g\n', xn);
fprintf('║  Número de iteraciones    = %d\n',    nIter);
fprintf('║  Valor de f(xn)           = %.4e\n',  fxn);
fprintf('║  Error δ = |xn - x_{n-1}|= %.4e\n',  delta);
fprintf('╚══════════════════════════════════════════╝\n');

% --- Gráfica de convergencia ---
figure('Name', 'Convergencia - Punto Fijo', 'NumberTitle', 'off');

subplot(1,2,1);
semilogy(tabla(:,1), abs(tabla(:,3)), 'b-o', 'LineWidth', 1.5, 'MarkerSize', 5);
xlabel('Iteración n');
ylabel('|f(x_n)|');
title('Residuo |f(x_n)|');
grid on;

subplot(1,2,2);
semilogy(tabla(:,1), tabla(:,4), 'r-s', 'LineWidth', 1.5, 'MarkerSize', 5);
xlabel('Iteración n');
ylabel('\delta = |x_n - x_{n-1}|');
title('Error estimado \delta');
grid on;

sgtitle('Convergencia del Método de Punto Fijo');
