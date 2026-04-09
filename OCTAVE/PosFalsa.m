function [Xn, N, Fx, Cerror] = PosFalsa(a,b,n,func)

  if (func(a)*func(b)>0)
    error('El intervalo seleccionado no contiene la raiz o contiene mas de una.')
  endif


  i=1;
  while (i <= n)

   xi = (a*func(b)-b*func(a))/(func(b)-func(a))

   disp("Valor del limite A")
   disp(a)
   disp("Valor del limite B")
   disp(b)
   disp("Valor Xi")
   disp(xi)
   disp("valor f(Xi)")
   disp(func(xi))
   disp("Cota de error")
   disp(abs(b-a)/2)

   disp("")

   if (func(a)*func(xi) < 0)
     b = xi;
   else
     a = xi;
   endif




   i=i+1;
  end

  EA = abs(b-a)/2;
  Xn = xi;
  N = i-1;
  Fx = func(xi);
  Cerror = EA;

endfunction

