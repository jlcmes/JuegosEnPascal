Program Molalidad;
Uses crt;
var Gramos, Matomica, Kilos, Total: real;
Begin
     Clrscr;
     Write ('Introduce los gramos del soluto--------->');
     Readln (Gramos);
     Write ('Introduce la masa atomica del soluto---->');
     Readln (Matomica);
     Write ('Introduce los kilos de disolvente------->');
     Readln (Kilos);
     Total:=((Gramos/Matomica)/Kilos);
     Writeln ('La molalidad de la disolución es: ',total:3:4);
     Readkey;
     Clrscr;
End.

