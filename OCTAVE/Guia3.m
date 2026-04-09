#{
a = 0
b = 10

display(f(3))

for i = 1:3

  m = (a + b)/2;

   disp("Valor del limite A")
   disp(a)
   disp("Valor del limite B")
   disp(b)
   disp("Valor medio ")
   disp(m)
   disp("valor f(m)")
   disp(f(m))
   disp("Cota de error")
   disp(abs(b-a)/2)
   disp("Error absoluto")
   disp(abs(0.3604217-m))  #da mas alto el error absoluto que la cota de error wtf ???

   disp("")

   if ((f(a)*f(m))<0)
     b = m;
   else
     a = m;
   endif

end

disp("resultado es: ")
disp(f(0.3604217))


[Xn N Fx error] = biseccion(0,10,3);
display(Xn)
display(e)

[Xn N Fx] = PosFalsa(0,1,5)
display(Xn)





[Xn N Fx Error] = biseccion(0,1,6)
display(Xn)





# ejercicio 5f)

x=-1:0.1:1;
y=f1(x);
#plot(x,y)

fa = @(x) f1(x);
[Xn, N, Fx, error] = biseccion(-1.3,1,20,fa)

#}


#ejercicio 6


#x=0:1:10000;
#y=F_306(x);
#plot(x,y)         # grafico la funcion

#fa = @(x) F_306(x);
#[Xn, N, Fx, error] = biseccion(1900,2100,50,fa);

#[Xn, N, Fx, error] = PosFalsa(1900,2100,5,fa)








#{
v = linspace(0, 100, 1000) ;  % 1000 puntos entre 0 y 100
F = F_306(v)

plot(v, F)

#}


#ejercicio 7:



#x=0:0.1:10;
#y=F_307(x);
#plot(x,y)

#fa = @(x) F_307(x);
#[Xn, N, Fx, error] = biseccion(0,6,20,fa)
                                                    # la raiz es 3.293
#[Xn, N, Fx, error] = PosFalsa(0,6,20,fa)







#Ejercicio 9:
  #ecuacion 5C


x=-pi/2:0.1:3*pi/2;
y= f3_5C(x);
plot(x,y)

fg = @(d) df3_5C(xd);
fg = @(y) g3_5C(y);
ff = @(x) f3_5C(x);


[xn, nIter, fxn, delta, tabla] = punto_fijo(fg, ff, -pi/2, 10^(-4), 300)

[Xn, N, Fx, Error] = biseccion(-pi/2,3*pi/2,50,ff)






























