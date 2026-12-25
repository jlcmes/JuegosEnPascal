Program MEDIACLASE;
Const
     Pi = 3.14159;
Var
    Volumen: Real;
    Radio: Real;
    Altura: Real;
Begin
Write('R = ');
Readln(Radio);
Write('H = ');
Readln(Altura);
Volumen := Pi*Radio*Radio*Altura;
Writeln('V = ',Volumen:5:2, ' m3 ');
 End.
