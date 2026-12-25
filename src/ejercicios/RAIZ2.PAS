Program MEDIACLASE;
Var
    A, B, X: Real;
Begin
Writeln(' Escriba una ecuación de la forma AX² + B = 0 ');
Write(' Coeficiente de X² (Ejem.: AX² => A)  => ');
Readln(A);
Write(' Valor de B (Ejem.: B => B)  => ');
Readln(B);
if (-B/A)>0 then X := Sqrt(-B/A);
begin
x:= -b/a;
Writeln(' El resultado es X = ', X:5:2);
End;
End.
