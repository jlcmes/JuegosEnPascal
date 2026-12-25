Program MEDIACLASE;
Var
    A, B, X: Real;
Begin
Writeln(' Escriba una ecuación de la forma AX² + B = 0 ');
Write(' Coeficiente de X² (Ejem.: AX² => A)  => ');
Readln(A);
Write(' Valor de B (Ejem.: B => B)  => ');
Readln(B);
{ CORREGIDO: con >0 se rechazaba B = 0, cuya solución es X = 0. }
{if (-B/A)>0 then}
if (-B/A)>=0 then
begin
  X := Sqrt(-B/A);
  Writeln(' El resultado es X = ', X:5:2);
End else writeln(' No hay solución real');
End.
