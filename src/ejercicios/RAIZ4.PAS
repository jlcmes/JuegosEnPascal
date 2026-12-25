Program Ecuacioncuadratica;
Var
    A, B, C, X, X2: Real;
Begin
Writeln(' Escriba una ecuación de la forma AX² + BX + C = 0 ');
Write(' Coeficiente de X² (Ejem.: Ax² => A)  => ');
Readln(A);
Write(' Coeficiente de BX (Ejem.: BX => B)   => ');
Readln(B);
Write(' Valor de C (Ejem.: C => C)           => ');
Readln(C);
{ CORREGIDO: con >0 se rechazaban las raíces dobles (discriminante 0). }
{if (B*B-4*A*C)>0 then}
if (B*B-4*A*C)>=0 then
begin
  { CORREGIDO: faltaban paréntesis. Solo se dividía la raíz cuadrada, y el
    resultado se multiplicaba por A en vez de dividirse entre 2*A. }
  {X := -B+Sqrt(B*B-4*A*C)/2*A;}
  {X2 := -B-Sqrt(B*B-4*A*C)/2*A;}
  X := (-B+Sqrt(B*B-4*A*C))/(2*A);
  X2 := (-B-Sqrt(B*B-4*A*C))/(2*A);
  Writeln(' Las raices de X son : ');
  Writeln(' X = ', X:5:2);
  Writeln(' X = ', X2:5:2);
End else writeln(' Error: No existe solución real');
End.
