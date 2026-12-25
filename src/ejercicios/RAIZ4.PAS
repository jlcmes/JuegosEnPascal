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
if (B*B-4*A*C)>0 then
begin
  X := -B+Sqrt(B*B-4*A*C)/2*A;
  X2 := -B-Sqrt(B*B-4*A*C)/2*A;
  Writeln(' Las raices de X son : ');
  Writeln(' X = ', X:5:2);
  Writeln(' X = ', X2:5:2);
End else writeln(' Error: No existe solución real');
End.
