{Juego hundir la flota, pedir coordenadas al programa y hacer que el programa el tablero y las coordenadas ya hechas.
Con cuadro de 10 por 10, hori-
zontal a a "" y de 0 a 9, cinco barcos, dos de tres y tres de dos}
program barkito;
uses crt,lib,present;
type
    lineas=array[0..9] of byte;
    cuadrado=array[0..9] of lineas;
const
     Carhor = '─';
     Carver = '│';
var
  xarrai,yarrai,turnototal, t,puntos1, ntankes, puntos2, hori, verti, ancho, largo, numero, X, Y, horizontal,
  seg,vertical, jugadores, puntos3, puntos4 : byte;
  v2, h2, ejex, ejey, ventanas, z, zi, zh, verticalidad, columna, fila, i, n: Byte;
  horizontalidad, car :char;
  tablero:cuadrado; {declaramos la variable tablero como matriz (x,y)}
   { ListaBytes : TListaBytes;
    Barcos : TBarcos;

{Barcos[3fila][3columna] para x,y}
{listabytes[2]:=X}
{x, y, i : Byte;

Procedure Hundido;
begin
x := 0;
repeat
      i := 50;
      repeat
      sound(i);
      i := i+1;
      Delay(7);
      until i = 275;
      x := x+1;
until x = 5;
Nosound;
end;

Procedure Disparo;
begin
      i := 0;
      repeat
      sound(i);
      i := i+1;
      Delay(1);
      until i = 1000;
      Delay(120);
      repeat
      sound(i);
      i := i-1;
      Delay(1);
      until i = 0;
Nosound;
end;

Procedure Tocado;
begin
i := 0;
  repeat
  i := i + 1;
  x := 50;
            repeat
            Delay(200);
            Sound(x);
            x := x + 10;
            until x = 90;
  until i = 3;
Delay(500);
Nosound;
end;}



Procedure LineaHorizontal(columna, fila, horizontal: Byte; carhor:char);
Begin
  Gotoxy(columna, fila); {posiciona el cursor en la zona especificada antes}
  For  i:=1 to horizontal do {para crear la linea horizontal}
  Begin
       Columna := Columna + 1;
       Gotoxy(columna, fila);
       Write(carhor);
  end;
end;

Procedure LineaVertical(columna, fila, vertical: Byte; carver :char);
Begin
  Gotoxy(columna, fila);
  For  i:=1 to vertical do
  Begin
     Fila := Fila + 1;
     Gotoxy(columna, fila);
     Write(carver);
  end;
end;

Procedure Cuadro(x,y,ancho,largo:byte; carhor,carver:char);
Begin
  LineaHorizontal(x,y,largo,carhor);
  LineaVertical(x,y,ancho,carver);
  LineaVertical(x+ancho,y,largo,carver);
  LineaHorizontal(x,y+largo,ancho,carhor);
end;

Procedure Esquinas(x,y,ancho,largo:byte);
Begin
  Gotoxy(x,y);
  Write('┌');
  Gotoxy(x+ancho,y);
  Write('┐');
  Gotoxy(x,y+largo);
  Write('└');
  Gotoxy(x+ancho,y+largo);
  Write('┘');
end;

Procedure Letras;
Begin
Gotoxy(5,2);
Textcolor(yellow);
Write(' 0123456789');
n:=0;
x := 3;
y := 3;
Textcolor(green);
repeat
y := y+1;
Gotoxy(x,y);
Write(n);
n := n+1;
until n = 10
end;

Procedure Tablerojuego;
Begin
Clrscr;
{Gotoxy(5,2);
Write(' A B C D E F G H I J '); }
Cuadro(5,3,11,11,carhor,carver);
Esquinas(5,3,11,11);
Letras;
end;

Procedure Ventanatablero;
begin
textbackground(brown);
{textbackground(1 + random(6)); {menos 1 para que no elija el valor 0, negro}
Window(6,4,15,13);
clrscr;
end;

Procedure Ventanacom;
begin
Textbackground(black);
Textcolor(white);
Window(1,1,40,25);
clrscr;
end;

Procedure CambiaVentanacom;
begin
Textbackground(black);
Textcolor(white);
Window(1,1,40,25);
end;

Procedure Ventanapeqini;
begin
Window(6, 4, 16, 13);
TextBackground(brown);
Textcolor(red);
end;

Procedure CambiaVentanapeq;
begin
Window(6, 4, 16, 13);
TextBackground(brown);
Textcolor(red);
end;

Procedure Letrablanca;
begin
Textcolor(lightgray);
end;

Procedure Ventanagraini;
begin
Window(18, 3, 40, 25);
TextBackground(blue);
Textcolor(white);
clrscr;
end;

Procedure CambiaVentanagra;
begin
Gotoxy(1,1);
Window(18, 3, 40, 25);
TextBackground(blue);
Textcolor(white);
end;

procedure flash;
begin
randomize;
clrscr;
repeat
x := Random(2);
if x = 1 then Textbackground(black) else
   begin
   Textcolor(black);
   Textbackground(white);
   end;
Writeln;
until keypressed;
clrscr;
end;

Procedure Start;
begin
puntos1 := 0;
puntos2 := 0;
turnototal := 1;
ntankes := 10;
flash;
end;


function ANumero(valor : Char) : Byte;
var Numero : Byte;
    Estado : Integer;
begin
   Val(Valor, Numero, Estado);
   if Estado = 0 then ANumero := Numero else ANumero := 0;
end;

Procedure horiz;
begin
repeat
Textcolor(yellow);
gotoxy(2,18);
Write('HORIZONTAL (0/9): ' ); {El usuario escribe un valor}
car := ScanT;  {El ordena lo lee}
Write(car);
if car in ['0'..'9'] then h2 := ANumero(Car);
until (car in ['0'..'9']) or (car = ESCAPE);
if Car = ESCAPE then
begin
   TextMode(CO80);
   window(1,1,80,24);
   ClrScr;
Writeln;
Writeln('    ROMPE-TANKETES EDICION 2.0 DELUS    ');
Writeln;
Writeln('    Realizado por:');
Writeln;
Writeln('    Jose Luis Cebrián');
Writeln('    Antonio Preciado ');
Writeln('    Antonio Lopez    ');
Writeln;
   Halt;
end;
end;

{Procedure horiz;
begin
repeat
x:=2;
y:=18;
gotoxy(x,y);
Write('HORIZONTAL (A/J): ' );
Read(h2);
horizontalidad := Ord(horizontalidad)-65;
until (horizontalidad >= 0) and (horizontalidad <= 9);
end;}

{Procedure vert;
begin
repeat
gotoxy(2,19);
Write('VERTICAL (0/9): ' );
Read(verticalidad);
until (verticalidad >= 0) and (verticalidad <= 9);
end;}

Procedure vert;
begin
repeat
Textcolor(green);
gotoxy(2,19);
Write('VERTICAL (0/9): ' );
car := ScanT;
Write(car);  {El ordena lo lee}
if car in ['0'..'9'] then verticalidad := ANumero(Car);
until (car in ['0'..'9']) or (car = ESCAPE);
if Car = ESCAPE then
begin
   TextMode(CO80);
   window(1,1,80,24);
   ClrScr;
Writeln;
Writeln('    ROMPE-TANKETES EDICION 2.0 DELUS    ');
Writeln;
Writeln('    Realizado por:');
Writeln;
Writeln('    Jose Luis Cebrián');
Writeln('    Antonio Preciado ');
Writeln('    Antonio Lopez    ');
Writeln;
   Halt;
end;
{disparo;}
end;

Procedure turno1;
begin
gotoxy(5,16);
Writeln(' Ataca PLAYER 1');
end;

Procedure turno2;
begin
gotoxy(5,16);
Writeln(' Ataca PLAYER 2');
end;

Procedure turno3;
begin
gotoxy(5,16);
Writeln(' Ataca PLAYER 3');
end;

Procedure turno4;
begin
gotoxy(5,16);
Writeln(' Ataca PLAYER 4');
end;

Procedure fin;
begin
NTANKES := NTANKES - 1;
if ntankes = 5 then
   begin
   Ventanacom;
   Writeln('                                  ');
   Writeln('            GÜEIMOBER             ');
   Writeln('                                  ');
   Textcolor(green);
   Writeln;
   Writeln('  Resultado final y comentarios:  ');
   Writeln;
   Writeln('  PLAYER 1 : ',puntos1,'000 PUNTOS   ');
      if puntos1 <> 0 then
         if puntos1 < 20 then
                 Writeln('  FALLAS MAS QUE UNA ESCOPETA DE FERIA')
                 else Writeln('  MUY BIEN, SIGUE ASI')
      else Writeln('  *  JUGADOR NEUTRAL  * ');

   Writeln;

   Writeln('  PLAYER 2 : ',puntos2,'000 PUNTOS   ');
   if puntos2 <> 0 then
         if puntos2 < 20 then
                 Writeln('  NO VALES PA ESTO')
                 else Writeln('  NASIO PA MATA')
      else Writeln('  *  JUGADOR NEUTRAL  * ');

   Writeln;

   Writeln('  PLAYER 3 : ',puntos3,'000 PUNTOS   ');
    if puntos3 <> 0 then
         if puntos3 < 20 then
                 Writeln('  MI ABUELA LO HABRIA HECHO MEJOR')
                 else Writeln('  ERES ASCENDIDO A: GENERAL')
      else Writeln('  *  JUGADOR NEUTRAL  * ');

   Writeln;

   Writeln('  PLAYER 4 : ',puntos4,'000 PUNTOS   ');
    if puntos4 <> 0 then
         if puntos4 < 20 then
                 Writeln('  NO VALES UNA MIERDA')
                 else Writeln('  ERES ASCENDIDO A: SARGENTO')
      else Writeln('  *  JUGADOR NEUTRAL  * ');


   Writeln;
   Writeln;
   Textcolor(red);
   Delay(5500);
   Seg := 9;
   Writeln(' ESTE MENSAJE SE AUTODESTRUIRA EN : ',seg);
repeat
   Gotoxy(37,20);
   seg := seg - 1;
   Write(seg);
   Delay(1000);
until seg = 0;
   textmode(co80);
   Clrscr;
Writeln;
Writeln('    ROMPE-TANKETES EDICION 2.0 DELUS    ');
Writeln;
Writeln('    Realizado por:');
Writeln;
Writeln('    Jose Luis Cebrián');
Writeln('    Antonio Preciado ');
Writeln('    Antonio Lopez    ');
Writeln;
   Halt;
   end
else

end;

Procedure Puntuacion;
begin
x := 3;
y := 1;
gotoxy(x,3);
Writeln('ROMPE-TANKETES DELUS');
gotoxy(x,4);
Writeln(' Cebri Follu y Luis ');
gotoxy(x,5);
Writeln(' Escape para Salir');
gotoxy(x,7);
Writeln('Puntuación:');
gotoxy(x,8);
Writeln(' PLAYER 1 = '{,puntos1});
gotoxy(x,10);
Writeln(' PLAYER 2 = '{,puntos2});
gotoxy(x,12);
Writeln(' PLAYER 3 = ');
gotoxy(x,14);
Writeln(' PLAYER 4 = ');
end;

Procedure Puntuacion2;
begin
x := 3;
y := 1;
gotoxy(16,8);
Writeln(puntos1:5);
gotoxy(16,10);
Writeln(puntos2:5);
gotoxy(16,12);
Writeln(puntos3:5);
gotoxy(16,14);
Writeln(puntos4:5);
end;

Procedure Arraiprinc;
begin
randomize;
repeat
z := z+1;
{ CORREGIDO: random(9) devuelve de 0 a 8, así que nunca había tanques en la
  fila ni en la columna 9. }
{ejex := random(9);}
{ejey := random(9);}
ejex := random(10);
ejey := random(10);
tablero[ejex, ejey] := 1;
{write(ejex,ejey); {desactivar para no ver los resultados}
until z = 20; {numero de tankes}
{delay(20000);}
end;


Procedure AntesdeArrai;
begin
xarrai := h2;
yarrai := verticalidad;
end;

Procedure Arrai1;
 begin
   if tablero[xarrai,yarrai] = 0 then
   {lo que hace el programa si da en tierra}
          begin
          cambiaventanagra;
          gotoxy(2, 20);
          writeln('Disparo Fallido'); {si es FALSE es que hay agua}
          cambiaventanapeq;
          gotoxy(h2+1,verticalidad+1);
          Write('▒');
          cambiaventanagra;
tablero[xarrai,yarrai]:=2;
delay(2000);
{tocado;}
          end
   else if tablero[xarrai,yarrai] = 1 then
   {lo que hace el programa si da a un tanke}
           begin
           cambiaventanagra;
           gotoxy(2, 20);
           writeln ('TANKE DESTRUIDO');
           cambiaventanapeq;
           gotoxy(h2+1,verticalidad+1);
           TextColor(Red+Blink);
           Write('X');
           cambiaventanagra;
           tablero[xarrai,yarrai]:=2;
           Inc(puntos1, ntankes);
           fin;
           delay(2000);
           {hundido;}
           end
   else if tablero[xarrai,yarrai] = 2 then
   {lo que hace el programa si da en una casilla ya disparada}
          begin
            cambiaventanagra;
            gotoxy(2,20);writeln('OBJETIVO EQUIVOCADO');
            delay(2000);
          end
          else
   end;


Procedure Arrai2;
 begin
   if tablero[xarrai,yarrai] = 0 then
   {lo que hace el programa si da en tierra}
          begin
          cambiaventanagra;
          gotoxy(2, 20);
          writeln('Disparo Fallido'); {si es FALSE es que hay agua}
          cambiaventanapeq;
          gotoxy(h2+1,verticalidad+1);
          Write('▒');
          cambiaventanagra;
tablero[xarrai,yarrai]:=2;
delay(2000);
          end
   else if tablero[xarrai,yarrai] = 1 then
   {lo que hace el programa si da a un tanke}
           begin
           cambiaventanagra;
           gotoxy(2, 20);
           writeln ('TANKE DESTRUIDO');
           cambiaventanapeq;
           gotoxy(h2+1,verticalidad+1);
           TextColor(Red+Blink);
           Write('X');
           cambiaventanagra;
           tablero[xarrai,yarrai]:=2;
           Inc(puntos2, ntankes);
           fin;
           delay(2000);
          end
   else if tablero[xarrai,yarrai] = 2 then
   {lo que hace el programa si da en una casilla ya disparada}
          begin
            cambiaventanagra;
            gotoxy(2,20);writeln('OBJETIVO EQUIVOCADO');
            delay(2000);
          end
          else
   end;





Procedure Arrai3;
 begin
   if tablero[xarrai,yarrai] = 0 then
   {lo que hace el programa si da en tierra}
          begin
          cambiaventanagra;
          gotoxy(2, 20);
          writeln('Disparo Fallido'); {si es FALSE es que hay agua}
          cambiaventanapeq;
          gotoxy(h2+1,verticalidad+1);
          Write('▒');
          cambiaventanagra;
tablero[xarrai,yarrai]:=2;
delay(2000);
          end
   else if tablero[xarrai,yarrai] = 1 then
   {lo que hace el programa si da a un tanke}
           begin
           cambiaventanagra;
           gotoxy(2, 20);
           writeln ('TANKE DESTRUIDO');
           cambiaventanapeq;
           gotoxy(h2+1,verticalidad+1);
           TextColor(Red+Blink);
           Write('X');
           cambiaventanagra;
           tablero[xarrai,yarrai]:=2;
           Inc(puntos3, ntankes);
           fin;
           delay(2000);
          end
   else if tablero[xarrai,yarrai] = 2 then
   {lo que hace el programa si da en una casilla ya disparada}
          begin
            cambiaventanagra;
            gotoxy(2,20);writeln('OBJETIVO EQUIVOCADO');
            delay(2000);
          end
          else
   end;






Procedure Arrai4;
 begin
   if tablero[xarrai,yarrai] = 0 then
   {lo que hace el programa si da en tierra}
          begin
          cambiaventanagra;
          gotoxy(2, 20);
          writeln('Disparo Fallido'); {si es FALSE es que hay agua}
          cambiaventanapeq;
          gotoxy(h2+1,verticalidad+1);
          Write('▒');
          cambiaventanagra;
tablero[xarrai,yarrai]:=2;
delay(2000);
          end
   else if tablero[xarrai,yarrai] = 1 then
   {lo que hace el programa si da a un tanke}
           begin
           cambiaventanagra;
           gotoxy(2, 20);
           writeln ('TANKE DESTRUIDO');
           cambiaventanapeq;
           gotoxy(h2+1,verticalidad+1);
           TextColor(Red+Blink);
           Write('X');
           cambiaventanagra;
           tablero[xarrai,yarrai]:=2;
           Inc(puntos4, ntankes);
           fin;
           delay(2000);
          end
   else if tablero[xarrai,yarrai] = 2 then
   {lo que hace el programa si da en una casilla ya disparada}
          begin
            cambiaventanagra;
            gotoxy(2,20);writeln('OBJETIVO EQUIVOCADO');
            delay(2000);
          end
          else
   end;


(*Procedure Arrai2;
 begin
   if tablero[xarrai,yarrai] = 0 then
   {lo que hace el programa si da en tierra}
          begin
          cambiaventanagra;
          gotoxy(2, 20);
          writeln('Disparo Fallido'); {si es FALSE es que hay agua}
          cambiaventanapeq;
          gotoxy(h2+1,verticalidad+1);
          Write('▒');
          cambiaventanagra;
tablero[xarrai,yarrai]:=2;
delay(2000);
          end
   else if tablero[xarrai,yarrai] = 1 then
   {lo que hace el programa si da a un tanke}
           begin
           cambiaventanagra;
           gotoxy(2, 20);
           writeln ('TANKE DESTRUIDO');
           puntoseg;
           cambiaventanapeq;
           gotoxy(h2+1,verticalidad+1);
           Write('X');
           cambiaventanagra;
           tablero[xarrai,yarrai]:=2;
           puntopri;
           delay(2000);
          end
   else if tablero[xarrai,yarrai] = 2 then
   {lo que hace el programa si da en una casilla ya disparada}
          begin
            cambiaventanagra;
            gotoxy(2,20);writeln('OBJETIVO EQUIVOCADO');
            delay(2000);
          end
          else
   end; *)

(*Procedure arraiprinc;
begin
ejex:=1; {inicializamos valores e variables de coordenadas}
ejey:=1;
{ahora se iniciliza el tablero con valores FALSE}
for z:=0 to 9 do
    begin
         for zi:=0 to 9 do
          begin
          tablero[ejex,ejey]:=false; {se pone false en la coordenada ejex,ejey}
         { write(tablero[ejex,ejey],' ',ejex,' ',ejey); {escribimos en pantalla
                                                       el valor de la casilla
                                                       y las coordenadas}
          inc(ejey); {incrementamos o sumanos el ejey}
          end;
      inc(ejex); {incrementamos o sumamos el ejex}

      ejey:=1; {ponemos al valor inicial 1 }
    end;

randomize; {inicializamos el contador aleatorio}
for zh:=1 to 10 do {creamos diez barcos aleatorios}
begin
ejex:=random(9); {generamos ejex aleatorio entre 0 y 9}
ejey:=random(9); {generamos ejey aleatorio entre 0 y 9}
tablero[ejex,ejey]:=true; {ponemos a TRUE el valor ejex,ejey de la tabla,
                          o sea que ponemos un barco}
end;
end;


Procedure arrai1;
begin
h2 := ejex;
Verticalidad := ejey;
{write('dime la coordenada x que quieres '); {preguntamos valor x
readln(ejex);
write('dime la coordenada y que quieres '); {preguntamos valor y
readln(ejey);}
if tablero[ejex,ejey] then
 {si el valor es TRUE, que hay un barco ...}
begin
   gotoxy(2, 20);
   writeln ('TANKE DESTRUIDO'); {te has cargado un barco}
   puntopri;
   cambiaventanapeq;
   gotoxy(1,1);
   gotoxy(h2,verticalidad);
   Write('X');
   cambiaventanagra;
end
   else
begin
   gotoxy(2, 20);
   writeln('Disparo Fallido'); {si es FALSE es que hay agua}
cambiaventanapeq;
   gotoxy(h2,verticalidad);
   Write('▒');
cambiaventanagra;
Delay(3000);
end;

end;

Procedure arrai2;
begin
h2 := ejex;
Verticalidad := ejey;
{write('dime la coordenada x que quieres '); {preguntamos valor x
readln(ejex);
write('dime la coordenada y que quieres '); {preguntamos valor y
readln(ejey);}
if tablero[ejex,ejey] then
 {si el valor es TRUE, que hay un barco ...}
begin
   gotoxy(2, 20);
   writeln ('TANKE DESTRUIDO'); {te has cargado un barco}
    puntoseg;
cambiaventanapeq;
   gotoxy(1,1);
   gotoxy(h2,verticalidad);
   Write('X');
cambiaventanagra;
end   else
   begin
   gotoxy(2, 20);
   writeln('Disparo Fallido'); {si es FALSE es que hay agua}
cambiaventanapeq;
   gotoxy(h2,verticalidad);
   Write('▒');
cambiaventanagra;
Delay(3000);
end;

end;*)


Procedure Juego;
begin
ventanacom;
arraiprinc;
tablerojuego;
ventanatablero;
letrablanca;
ventanapeqini;
cambiaventanacom;
ventanagraini;

{ cambiaventanagra;
 letrablanca;

 ventanapeqini;
 cambiaventanagra;
 ventanagraini;
 cambiaventanacom;
 tablerojuego;}
 repeat
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno1;
 horiz;
 vert;
 antesdearrai;
 arrai1;
{ entreturno;
 {segundo turno, turno jugador 2 convencional}
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno2;
 horiz;
 vert;
 antesdearrai;
 arrai2;
{ entreturno; }
until Ntankes = 5;
end;

Procedure Juego3;
begin
ventanacom;
arraiprinc;
tablerojuego;
ventanatablero;
letrablanca;
ventanapeqini;
cambiaventanacom;
ventanagraini;

{ cambiaventanagra;
 letrablanca;

 ventanapeqini;
 cambiaventanagra;
 ventanagraini;
 cambiaventanacom;
 tablerojuego;}
 repeat
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno1;
 horiz;
 vert;
 antesdearrai;
 arrai1;
{ entreturno;
 {segundo turno, turno jugador 2 convencional}
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno2;
 horiz;
 vert;
 antesdearrai;
 arrai2;
{ entreturno; }
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno3;
 horiz;
 vert;
 antesdearrai;
 arrai3;
{ entreturno; }

until Ntankes = 5;
end;


Procedure Juego4;
begin
ventanacom;
arraiprinc;
tablerojuego;
ventanatablero;
letrablanca;
ventanapeqini;
cambiaventanacom;
ventanagraini;

{ cambiaventanagra;
 letrablanca;

 ventanapeqini;
 cambiaventanagra;
 ventanagraini;
 cambiaventanacom;
 tablerojuego;}
 repeat
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno1;
 horiz;
 vert;
 antesdearrai;
 arrai1;
{ entreturno;
 {segundo turno, turno jugador 2 convencional}
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno2;
 horiz;
 vert;
 antesdearrai;
 arrai2;
{ entreturno; }
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno3;
 horiz;
 vert;
 antesdearrai;
 arrai3;
{ entreturno; }
 letrablanca;
 ventanagraini;
 puntuacion;
 puntuacion2;
 turno4;
 horiz;
 vert;
 antesdearrai;
 arrai4;

until Ntankes = 5;
end;

Procedure instruc;
begin
gotoxy(1,1);
TextBackground(black);
clrscr;
TextBackground(YELLOW);
Textcolor(BLACK);
Writeln('           * INSTRUCCIONES   *          ');
TextBackground(black);
Textcolor(red);
Writeln;
Textcolor(magenta);
Writeln('  Los jugadores deben destruir          ');
Writeln('  todos los tanques del ordenador.      ');
Writeln;
Writeln('  El nº de puntos por cada tanke        ');
Writeln('  derribado irá disminuyendo.           ');
Writeln;

Writeln;
repeat
Write(  '  Escoge el nº de jugadores (2/4): ');
Readln(jugadores);
until (jugadores <=4) and (jugadores>=2);

end;

Begin
{Write(' Escribe tu nombre
}
circulo;
textmode(co40);
Writeln;
TextBackground(white);
Textcolor(blue+blink);
Write('   BIENVENIDO A ROMPE-TANKETES DELUS    ');
write('                                        ');
window(1, 4, 40, 24);
instruc;
ventanacom;
Letrablanca;
Gotoxy(1,1);
{arraiprinc;}
{Cuadrado[1] := ListaBytes;
Fila[c]:=x;}
 { FillChar(cuadrado, SizeOf(cuadrado), '0');
}
start;
if (jugadores = 2) then juego else
 if (jugadores = 3) then juego3 else
  if (jugadores = 4) then juego4 else
end.
