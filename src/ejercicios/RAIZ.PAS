Program MEDIACLASE;
Var
    A, B, X: Real;
Begin
Writeln(' Escriba una ecuación de la forma AX² + B = 0 ');
Write(' Coeficiente de X² (Ejem.: Ax² => A)  => ');
Readln(A);
Write(' Valor de B (Ejem.: B => B)  => ');
Readln(B);
X := Sqrt(-B/A);
Writeln(' El resultado es X = ', X:5:2);
End.
