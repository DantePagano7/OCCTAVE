function [Xn, N, Fx, Error] = biseccion(a,b,n,func)

  if (func(a)*func(b)>0)
    error('El intervalo seleccionado no contiene la raiz o contiene mas de una.')
  endif

  m = (a + b)/2;
  EA = abs(b-a)/2;
  i=1;
  while (i <= n && EA > 10^(-4))

  m = (a + b)/2;
  EA = abs(b-a)/2;
   disp("Valor del limite A")
   disp(a)
   disp("Valor del limite B")
   disp(b)
   disp("Valor medio ")
   disp(m)
   disp("valor f(m)")
   disp(func(m))
   disp("Cota de error")
   disp(abs(b-a)/2)

   disp("")

   if (func(a)*func(m)<0)
     b = m;
   else
     a = m;
   endif

   i=1+i;
  end


  Xn = m;
  N = i-1;
  Fx = func(m);
  Error = EA;
endfunction

