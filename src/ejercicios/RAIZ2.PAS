Program MEDIACLASE;
Var
    A, B, X: Real;
Begin
Writeln(' Escriba una ecuación de la forma AX² + B = 0 ');
Write(' Coeficiente de X² (Ejem.: AX² => A)  => ');
Readln(A);
Write(' Valor de B (Ejem.: B => B)  => ');
Readln(B);
{ CORREGIDO: la raíz calculada se perdía al asignar después -b/a, y sin
  solución real se mostraba igualmente un resultado. }
{if (-B/A)>0 then X := Sqrt(-B/A);}
if (-B/A)>=0 then
begin
{x:= -b/a;}
X := Sqrt(-B/A);
Writeln(' El resultado es X = ', X:5:2);
{End;}
End else writeln(' No hay solución real');
End.
