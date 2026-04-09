% =========================================================
%  MÉTODO DE NEWTON-RAPHSON
%  Encuentra la solución aproximada de f(x) = 0
%  usando la iteración:  x_{n+1} = x_n - f(x_n) / f'(x_n)
%
%  ENTRADAS:
%    f       - función original             f(x) = 0  (function handle)
%    df      - derivada de f               f'(x)     (function handle)
%    x0      - aproximación inicial
%    tol     - tolerancia para el error δ = |x_n - x_{n-1}|
%    maxIter - número máximo de iteraciones permitidas
%
%  SALIDAS:
%    xn      - solución aproximada
%    nIter   - número de iteraciones realizadas
%    fxn     - valor de f(xn)  (residuo)
%    delta   - error estimado |xn - x_{n-1}| en la última iteración
%    tabla   - matriz con el historial: [n, xn, f(xn), f'(xn), delta]
% =========================================================

function [xn, nIter, fxn, delta, tabla] = newton_raphson(f, df, x0, tol, maxIter)

  % --- Validación de argumentos ---
  if nargin < 5, maxIter = 100;  end
  if nargin < 4, tol     = 1e-6; end

  % --- Inicialización ---
  xn    = x0;
  delta = Inf;
  tabla = [];

  fprintf('\n======================================================\n');
  fprintf('           MÉTODO DE NEWTON-RAPHSON\n');
  fprintf('======================================================\n');
  fprintf('  x0      = %.10g\n', x0);
  fprintf('  Tol     = %.2e\n',  tol);
  fprintf('  maxIter = %d\n',    maxIter);
  fprintf('------------------------------------------------------\n');
  fprintf('  %4s  %18s  %14s  %14s  %14s\n', ...
          'n', 'xn', 'f(xn)', "f'(xn)", 'delta');
  fprintf('------------------------------------------------------\n');

  for k = 1:maxIter

    fval  = f(xn);      % f(x_n)
    dfval = df(xn);     % f'(x_n)

    % --- Verificar derivada nula (división por cero) ---
    if abs(dfval) < eps
      fprintf('  ERROR: f''(x_n) ≈ 0 en x = %.10g. El método falla.\n', xn);
      nIter = k - 1;
      fxn   = fval;
      return
    end

    x_nuevo = xn - fval / dfval;   % iteración de Newton-Raphson
    delta   = abs(x_nuevo - xn);   % error estimado
    fxn     = f(x_nuevo);          % residuo en la nueva aproximación

    tabla = [tabla; k, x_nuevo, fxn, dfval, delta];

    fprintf('  %4d  %18.10g  %14.6e  %14.6e  %14.6e\n', ...
            k, x_nuevo, fxn, dfval, delta);

    xn = x_nuevo;

    % --- Criterio de parada ---
    if delta < tol
      nIter = k;
      fprintf('------------------------------------------------------\n');
      fprintf('  Convergencia alcanzada en %d iteraciones.\n', nIter);
      fprintf('======================================================\n\n');
      return
    end

  end

  % Si se agota el número máximo de iteraciones
  nIter = maxIter;
  fprintf('------------------------------------------------------\n');
  fprintf('  ADVERTENCIA: no convergió en %d iteraciones.\n', maxIter);
  fprintf('======================================================\n\n');

end


% =========================================================
%  BLOQUE DE EJEMPLO — ejecutar directamente este archivo
%  Problema: resolver  x^3 - 2x - 5 = 0
%            f'(x) = 3x^2 - 2
% =========================================================

% --- Definición de funciones ---
f  = @(x) x.^3 - 2.*x - 5;
df = @(x) 3.*x.^2 - 2;

% --- Parámetros de entrada ---
x0      = 2.0;    % punto inicial
tol     = 1e-10;  % tolerancia
maxIter = 50;     % iteraciones máximas

% --- Llamada al método ---
[xn, nIter, fxn, delta, tabla] = newton_raphson(f, df, x0, tol, maxIter);

% --- Resumen de resultados ---
fprintf('╔══════════════════════════════════════════╗\n');
fprintf('║         RESUMEN DE RESULTADOS            ║\n');
fprintf('╠══════════════════════════════════════════╣\n');
fprintf('║  Solución aproximada  xn  = %.10g\n', xn);
fprintf('║  Número de iteraciones    = %d\n',    nIter);
fprintf('║  Valor de f(xn)           = %.4e\n',  fxn);
fprintf('║  Error δ = |xn - x_{n-1}|= %.4e\n',  delta);
fprintf('╚══════════════════════════════════════════╝\n');

% --- Gráfica 1: función y raíz encontrada ---
figure('Name', 'Newton-Raphson — Función y raíz', 'NumberTitle', 'off');
x_plot = linspace(x0 - 2, xn + 2, 400);
y_plot = f(x_plot);

hold on;
plot(x_plot, y_plot, 'b-',  'LineWidth', 2, 'DisplayName', 'f(x)');
plot(xn,     0,      'ro',  'MarkerSize', 10, 'MarkerFaceColor', 'r', ...
     'DisplayName', sprintf('Raíz ≈ %.6g', xn));
yline(0, 'k--', 'LineWidth', 0.8);
xlabel('x');
ylabel('f(x)');
title('Función f(x) y raíz aproximada');
legend('Location', 'best');
grid on;
hold off;

% --- Gráfica 2: convergencia ---
figure('Name', 'Newton-Raphson — Convergencia', 'NumberTitle', 'off');

subplot(1,2,1);
semilogy(tabla(:,1), abs(tabla(:,3)), 'b-o', 'LineWidth', 1.5, 'MarkerSize', 5);
xlabel('Iteración n');
ylabel('|f(x_n)|');
title('Residuo |f(x_n)|');
grid on;

subplot(1,2,2);
semilogy(tabla(:,1), tabla(:,5), 'r-s', 'LineWidth', 1.5, 'MarkerSize', 5);
xlabel('Iteración n');
ylabel('\delta = |x_n - x_{n-1}|');
title('Error estimado \delta');
grid on;

sgtitle('Convergencia del Método de Newton-Raphson');
