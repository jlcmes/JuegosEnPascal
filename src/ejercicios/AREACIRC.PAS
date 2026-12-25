Program MEDIACLASE;
Const
     Pi = 3.14159;
Type
     TRadio = Real;
Var
    Superficie: Real;
    Radio: TRadio;
Begin
     Write('R = ');
     Readln(Radio);
     Superficie := Pi*Radio*Radio;
     Writeln('S = ', Superficie:5:2);
End.
