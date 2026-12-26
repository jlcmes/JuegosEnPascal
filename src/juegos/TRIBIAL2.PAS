program tribial;

uses raton,lib,graph,crt;

Type
    Tpregunta = Record
    Enunciado : String;
    Respuesta : Array [1..3] of string;
    Resultado : char;
    end;

Var
   Contestacion : Char;

   FichPregunta : File of TPregunta;
   Pregunta : TPregunta;
   Ficherodat : String;
   NumPregunta : Longint;
 Gd, Gm: Integer;
 Radius: Integer;
 x, y: Integer;
 clasecolor, categoria : string;
 colorpregunta : word;
 jugador : byte;
 azul1, rosa1, marron1, verde1, naranja1 : byte;
 azul2, rosa2, marron2, verde2, naranja2 : byte;
 respuesta : byte;
 nrespuesta : char;
 Nkesos1, Nkesos2 : byte;
 tiempo, tiemporeal,
 puntos1, puntos2 : Longint;



 (******** EFECTOS GRAFICOS DE TRANSICION Y ELEMENTOS DEL PROGRAMA *********)

Procedure Sonido;
begin
Sound(330);
Delay(500);
Nosound;
Delay(200);
end;

Procedure BarridoVertical(Color : Word);
{DOS BARRAS, UNA SUPERIOR Y OTRA INFERIOR, BORRAN LA PANTALLA}
Var
Repeticiones : Integer;
Begin
Repeticiones := 0;
Setcolor(Color);
repeat
Line(0, repeticiones, 700, repeticiones);
Line(0, 500-repeticiones, 700, 500-repeticiones);
repeticiones := repeticiones + 1;
Delay(1);
until repeticiones = 251;
end;

Procedure BarridoHorizontal(Color : Word);
{DOS BARRAS, UNA IZQUIERDA Y OTRA DERECHA, BORRAN LA PANTALLA}
Var
Repeticiones : Integer;
Begin
Repeticiones := 0;
Setcolor(Color);
repeat
Line(repeticiones, 0, repeticiones, 500);
Line(630 - repeticiones, 0, 630 - repeticiones, 500);
repeticiones := repeticiones + 1;
Delay(1);
until repeticiones = 316;
end;

Procedure BarraVertical(Color : Word);
{UNA BARRA IZQUIERDA APARECE EN LA PANTALLA SIN LLENARLA}
Var
repeticiones : integer;
begin
Repeticiones := 0;
Setcolor(Color);
repeat
Line(repeticiones, 0, repeticiones, 500);
repeticiones := repeticiones + 1;
Delay(2);
until repeticiones = 120;
end;

Procedure BarraHorizontal(Color : Word);
{UNA BARRA INFERIOR APARECE EN LA PANTALLA SIN LLENARLA}
Var
repeticiones : integer;
begin
Repeticiones := 0;
Setcolor(Color);
repeat
Line(120, 500-repeticiones, 700, 500-repeticiones);
repeticiones := repeticiones + 1;
Delay(2);
until repeticiones = 40;
end;

Procedure BarraTitulo;
begin
Setcolor(Colorpregunta);
Rectangle(120, 0, 650, 50);
Floodfill(125, 2, colorpregunta);
Setcolor(White);
SetTextStyle(SansSerifFont, HorizDir, 4);
OutTextXY(125, 17, Categoria);
end;

Procedure Barrapregunta;
begin
Setcolor(Darkgray);
Rectangle(130, 204, 600, 225);
Rectangle(130, 255, 600, 274);
Rectangle(130, 304, 600, 325);
Bar(500, 380, 550, 410);
SetTextStyle(SansSerifFont, HorizDir, 1);
Setcolor(white);
OutTextXY(503, 381, 'SALIR');
end;

Function IrAlCentro : integer;
{USAR ANTES DE CREAR UNA FIGURA CON LAS COORDENADAS 'X' E 'Y' PARA CENTRARLA}
Var
xcentral, ycentral : integer;
begin
xcentral := round(getmaxX / 2);
ycentral := round(getmaxY / 2);
moveto(Xcentral, Ycentral);
x := xcentral;
y := ycentral;
end;

Procedure TextoVentanaTexto(Color_de_fuente : Word; Texto : String);
{ESCRIBE UN TEXTO INDICANDO SU COLOR}
Begin
Setcolor(Color_de_fuente);
SetTextStyle(SansSerifFont, HorizDir, 4);
OutTextXY(225, 219, Texto);
Delay(300);
End;

Procedure VentanaTexto(Color : Word; Respuesta : Char);
{CREA UNA VENTANA COMPLETA DESDE EL CENTRO Y LA LLENA DE COLOR}
Var
repeticiones : integer;
begin
{valores iniciales}
IrAlCentro;
repeticiones := 0;
Setcolor(Color);
repeat
repeticiones := repeticiones + 1;
Rectangle(x-repeticiones, y-repeticiones, x+repeticiones, y+repeticiones);
if Respuesta = 'S' then Sound(460+repeticiones) else Sound(700-repeticiones)
until repeticiones = 320;
Nosound;
end;

Procedure Borrapantalla;
{PONE LA PANTALLA DE COLOR NEGRO}
begin
SetBkColor(black);
Cleardevice;
end;

 (****** PRESENTACION DEL PROGRAMA, BASADA EN EFECTOS ANTERIORES *********)

Procedure Espiral;
var
repeticiones, radius : integer;
tecla : char;
begin
randomize;
repeticiones := 0;
repeat
repeticiones := repeticiones + 1;
Setcolor(Random(GetMaxColor)+1);
for Radius := 1 to 500 do
Arc({100}300, {100}250, 200 + radius, 90 + (radius * 10), Radius);
until repeticiones = 3;

{Crea el fondo del texto de presentación}
Repeticiones := 0;
Setcolor(black);
repeat
Line(repeticiones, 150, repeticiones, 300);
Line(700 - repeticiones, 150, 700 - repeticiones, 300);
repeticiones := repeticiones + 1;
until repeticiones = 500;

{Crea el texto de presentación}
Setcolor(White);
SetTextStyle(SansSerifFont, HorizDir, 4);
OutTextXY(42, 220, 'EDICION DELUS');
SetTextStyle(SansSerifFont, HorizDir, 8);
tecla := #0;
repeat
SetColor(Random(GetMaxColor)+1);
Delay(500);
OutTextXY(30, 140, 'TRIBIAL PURSUY');
mouse_check;
if keypressed then
begin
   tecla := ScanT;
   if tecla = ESCAPE then
     begin
       Closegraph;
       Nosound;
       Halt(1)
       end;
end;
{ CORREGIDO: ScanT ya se ha llevado la tecla, así que keypressed volvía a dar
  False y la pantalla no avanzaba con el teclado, solo con el ratón. }
{until keypressed or (mouse.button <> 0);}
until (tecla <> #0) or (mouse.button <> 0);

BarridoVertical(Darkgray);
BarraVertical(Black);
end;

Procedure Ganador(Ganador : byte);
var
repeticiones, radius : integer;
tecla : char;
begin
BarridoVertical(Black);
randomize;
Setcolor(Red);
for Radius := 1 to 500 do
Arc({100}300, {100}250, 200 + radius, 90 + (radius * 10), Radius);

{Crea el fondo del texto de presentación}
Setcolor(black);
repeticiones := 0;
repeat
Line(repeticiones, 150, repeticiones, 300);
Line(700 - repeticiones, 150, 700 - repeticiones, 300);
repeticiones := repeticiones + 1;
until repeticiones = 500;

{Crea el texto de presentación}

if ganador = 1 then

begin
SetTextStyle(SansSerifFont, HorizDir, 6);
tecla := #0;
repeat
SetColor(Random(GetMaxColor)+1);
Delay(500);
OutTextXY(80, 180, 'JUGADOR 1 GANA');
mouse_check;
if keypressed then
begin
   tecla := ScanT;
   if tecla = ESCAPE then
     begin
       Closegraph;
       Nosound;
       Halt(1)
       end;
end;
{ CORREGIDO: igual que en Espiral. }
{until keypressed or (mouse.button <> 0);}
until (tecla <> #0) or (mouse.button <> 0);
end

   else

begin
SetTextStyle(SansSerifFont, HorizDir, 6);
tecla := #0;
repeat
SetColor(Random(GetMaxColor)+1);
Delay(500);
OutTextXY(80, 180, 'JUGADOR 2 GANA');
mouse_check;
if keypressed then
begin
   tecla := ScanT;
   if tecla = ESCAPE then
     begin
       Closegraph;
       Nosound;
       Halt(1)
       end;
end;
{ CORREGIDO: igual que en Espiral. }
{until keypressed or (mouse.button <> 0);}
until (tecla <> #0) or (mouse.button <> 0);
end;

BarridoVertical(Black);
end;

Procedure Creditos;
Begin
Setcolor(Lightgray);
SetTextStyle(TriplexFont, VertDir, 6);
OutTextXY(30, 10, 'REALIZADO POR:');
Delay(1500);
Setcolor(black);
SetTextStyle(SansSerifFont, HorizDir, 5);
OutTextXY(200, 140, 'JOSE LUIS CEBRIAN');
Delay(1500);
OutTextXY(200, 190, 'LUIS PRECIADO');
Delay(1500);
OutTextXY(200, 240, 'ANTONIO LOPEZ');
Delay(2500);
end;

Procedure RCorrecta;
begin
ventanatexto(blue,'S');
Textoventanatexto(white,'    BIEN ');
Delay(2000);
end;

Procedure RFallida;
begin
ventanatexto(red,'N');
Textoventanatexto(white,'  FALLASTE ');
Delay(2000);
end;

 (*********************************************************)
 (************* CUERPO PRINCIPAL DEL PROGRAMA *************)
 (*********************************************************)

Procedure Cuadrokesos(x, y : integer);
begin

Setcolor(White);
Rectangle(10, x, 110, y);
Line(30, x, 30, y);
Line(50, x, 50, y);
Line(70, x, 70, y);
Line(90, x, 90, y);
end;

Procedure Cuadro1;
begin
CuadroKesos(36, 56);
end;

Procedure Cuadro2;
begin
CuadroKesos(126, 146);
end;

Procedure LlenaColor;
begin
floodfill(15, 305, getcolor);
end;

Procedure SeleccionaColor;
var
color : byte;
repeticiones : integer;
begin
randomize;
Setcolor(Lightgray);
Rectangle(10, 300, 110, 400);
Repeticiones := 220;
repeat
Repeticiones := repeticiones + 1;
Sound(Repeticiones);
color := Random(6);
{distincion del color}
if color = 1 {azul} then
         begin
         setfillstyle(1, blue);
         Llenacolor;
         ClaseColor := 'AZUL';
         Colorpregunta := blue;
         Categoria := 'GEOGRAFIA';
         end else
if color = 2 {rosa} then
         begin
         setfillstyle(1, magenta);
         Llenacolor;
         ClaseColor := 'ROSA';
         Colorpregunta := magenta;
         Categoria := 'ESPECTACULOS';
         end else
if color = 3 {marron} then
         begin
         setfillstyle(1, red);
         Llenacolor;
         ClaseColor := 'MARRON';
         Colorpregunta := red;
         Categoria := 'ARTE-LITERATURA';
         end else
if color = 4 {verde} then
         begin
         setfillstyle(1, green);
         Llenacolor;
         Clasecolor := 'VERDE';
         Colorpregunta := green;
         Categoria := 'CIENCIA-NATURALEZA';
         end else
if color >= 5 {naranja} then
         begin
         setfillstyle(1, brown);
         Llenacolor;
         Clasecolor := 'NARANJA';
         Colorpregunta := brown;
         Categoria := 'DEPORTE-OCIO';
         end else
begin
{o sea, nada}
end;
until repeticiones = 330;
Nosound;
BarraTitulo;
Delay(500);
end;

Procedure Kesito;
{UTILIZADO SOLO CUANDO UN JUGADOR ACIERTE UNA PREGUNTA}
begin
     {PARA UNA PREGUNTA AZUL}
     if Colorpregunta = blue then
     if jugador = 1 then
     begin
     azul1 := 1;
     puntos1 := puntos1 + (tiemporeal*500);
     end
     else
     begin
     azul2 := 1;
     puntos2 := puntos2 + (tiemporeal*500);
     end
     else

     {PARA UNA PREGUNTA ROSA}
     if Colorpregunta = magenta then
     if jugador = 1 then
     begin
     rosa1 := 1;
     puntos1 := puntos1 + (tiemporeal*500);
     end
     else
     begin
     rosa2 := 1;
     puntos2 := puntos2 + (tiemporeal*500);
     end
     else

     {PARA UNA PREGUNTA MARRON}
     if Colorpregunta = red then
     if jugador = 1 then
     begin
     marron1 := 1;
     puntos1 := puntos1 + (tiemporeal*500);
     end
     else
     begin
     marron2 := 1;
     puntos2 := puntos2 + (tiemporeal*500);
     end
     else

     {PARA UNA PREGUNTA VERDE}
     if Colorpregunta = green then
     if jugador = 1 then
     begin
     verde1 := 1;
     puntos1 := puntos1 + (tiemporeal*500);
     end
     else
     begin
     verde2 := 1;
     puntos2 := puntos2 + (tiemporeal*500);
     end
     else

     {PARA UNA PREGUNTA NARANJA}
     if Colorpregunta = brown then
     if jugador = 1 then
     begin
     naranja1 := 1;
     puntos1 := puntos1 + (tiemporeal*500);
     end
     else
     begin
     naranja2 := 1;
     puntos2 := puntos2 + (tiemporeal*500);
     end
     else

end;

(***** TODO EL TOCHO SIGUIENTE PARA PONER LOS KESITOS DE LOS JUGADORES *****)

Procedure Kazul1;
begin
     {PARA UNA KESITO AZUL}
     if azul1 = 1 then
     begin
     setcolor(blue);
     rectangle(10,36,30,56);
     end
     else
end;

Procedure Krosa1;
begin
     {PARA UNA KESITO ROSA}
     if rosa1 = 1 then
     begin
     setcolor(magenta);
     rectangle(30,36,50,56);
     end
     else
end;

Procedure Kmarron1;
begin
     {PARA UNA KESITO MARRON}
     if marron1 = 1 then
     begin
     setcolor(red);
     rectangle(50,36,70,56);
     end
     else
end;

Procedure Kverde1;
begin
     {PARA UNA KESITO VERDE}
     if verde1 = 1 then
     begin
     setcolor(green);
     rectangle(70,36,90,56);
     end
     else
end;

Procedure Knaranja1;
begin
     {PARA UNA KESITO NARANJA}
     if naranja1 = 1 then
     begin
     setcolor(brown);
     rectangle(90,36,110,56);
     end
     else
end;

Procedure PoneKesitos1;
begin
     Kazul1;
     Krosa1;
     Kmarron1;
     Kverde1;
     Knaranja1;
end;

Procedure Kazul2;
begin
     {PARA UNA KESITO AZUL}
     if azul2 = 1 then
     begin
     setcolor(blue);
     rectangle(10,126,30,146);
     end
     else
end;

Procedure Krosa2;
begin
     {PARA UNA KESITO ROSA}
     if rosa2 = 1 then
     begin
     setcolor(magenta);
     rectangle(30,126,50,146);
     end
     else
end;

Procedure Kmarron2;
begin
     {PARA UNA KESITO MARRON}
     if marron2 = 1 then
     begin
     setcolor(red);
     rectangle(50,126,70,146);
     end
     else
end;

Procedure Kverde2;
begin
     {PARA UNA KESITO VERDE}
     if verde2 = 1 then
     begin
     setcolor(green);
     rectangle(70,126,90,146);
     end
     else
end;

Procedure Knaranja2;
begin
     {PARA UNA KESITO NARANJA}
     if naranja2 = 1 then
     begin
     setcolor(brown);
     rectangle(90,126,110,146);
     end
     else
end;

Procedure PoneKesitos2;
begin
     Kazul2;
     Krosa2;
     Kmarron2;
     Kverde2;
     Knaranja2;
end;

function ANumero(valor : Char) : Byte;
var Numero : Byte;
    Estado : Integer;
begin
   Val(Valor, Numero, Estado);
   if Estado = 0 then ANumero := Numero else ANumero := 0;
end;

Procedure BarraTiempo;
begin
tiempo := 0;
Setcolor(Red);
tiemporeal := 0;
nrespuesta := #0;
setmousearea(120, 60, 600, 430);
show_mouse;
mouse.button := 0;
  repeat
     mouse_check;
     Line(639-tiempo, 461, 639-tiempo, 500);
     tiempo := tiempo + 1;
     Delay(79);

     Tiemporeal := Trunc(521-tiempo);
     {en el caso de que se pulse una tecla ...}


     if keypressed or (mouse.button <> 0) then
     begin
       if keypressed then
       begin
          nrespuesta := ScanT;
          {si la tecla está entre el 1 y el 3 o ESCAPE, entonces ...}
          if nrespuesta = ESCAPE then
          begin
            Closegraph;
            Nosound;
            Halt(1)
          end;
       end;

        if (mouse.button <> 0) then
           if (mouse.x > 130) and (mouse.x < 600) and (mouse.y > 204) and (mouse.y < 325) then
        begin
        {respuesta 1}
            if ((mouse.y > 204) and (mouse.y < 225)) then nrespuesta := '1';
            if ((mouse.y > 255) and (mouse.y < 274)) then nrespuesta := '2';
            if ((mouse.y > 304) and (mouse.y < 325)) then nrespuesta := '3';
        end;
           if (mouse.x > 500) and (mouse.x < 550) and (mouse.y > 380) and (mouse.y < 410) then
         begin
            Closegraph;
            Nosound;
            Halt(1)
          end;
        end;
      if tiempo >= 390 then sound(tiempo-230);
  {Si el tiempo se termina, sale del bucle}
  until (tiempo = 520) or (nrespuesta in ['1'..'3']);
  Nosound;
  hide_mouse;
end;


{ PARTE IMPORTANTE DEL PROGRAMA DE JUEGO }

Procedure Compruebankesos1;
begin
nkesos1 := 0;

if azul1 = 1 then nkesos1 := nkesos1 + 1
else begin end;

if rosa1 = 1 then nkesos1 := nkesos1 + 1
else begin end;

if marron1 = 1 then nkesos1 := nkesos1 + 1
else begin end;

if verde1 = 1 then nkesos1 := nkesos1 + 1
else begin end;

if naranja1 = 1 then nkesos1 := nkesos1 + 1
else begin end;

if nkesos1 = 5 then
begin
Ganador(1);
Closegraph;
Writeln;
Writeln('               FIN DEL JUEGO        ');
Writeln;
Writeln('       EL JUGADOR 1 GANA LA PARTIDA ');
Writeln;
Writeln;
Writeln('       PUNTOS DEL JUGADOR 1 :');
Sonido;
Delay(1000);
Write('                ',puntos1);
Sonido;
Delay(1000);
Write(' + BONUS de 1.000.000 = ');
Sonido;
Write(puntos1 + 1000000);
Sonido;
Writeln;
Writeln;
Writeln('       PUNTOS DEL JUGADOR 2 :');
Sonido;
Delay(1000);
Writeln('                ',puntos2+100000);
Sonido;
Delay(3000);
Halt(1);
end
else;
end;

Procedure Compruebankesos2;
begin
nkesos2 := 0;

if azul2 = 1 then nkesos2 := nkesos2 + 1
else begin end;

if rosa2 = 1 then nkesos2 := nkesos2 + 1
else begin end;

if marron2 = 1 then nkesos2 := nkesos2 + 1
else begin end;

if verde2 = 1 then nkesos2 := nkesos2 + 1
else begin end;

if naranja2 = 1 then nkesos2 := nkesos2 + 1
else begin end;

if nkesos2 = 5 then
begin
Ganador(2);
Closegraph;
Writeln;
Writeln('               FIN DEL JUEGO        ');
Writeln;
Writeln('       EL JUGADOR 2 GANA LA PARTIDA ');
Writeln;
Writeln;
Writeln('       PUNTOS DEL JUGADOR 1 :');
Sonido;
Delay(1000);
Writeln('                ',puntos1);
Sonido;
Delay(3000);
Writeln;
Writeln;
Writeln('       PUNTOS DEL JUGADOR 2 :');
Sonido;
Delay(1000);
Write('                ',puntos2+100000);
Sonido;
Delay(1000);
Write(' + BONUS de 1.000.000 = ');
Sonido;
Write(puntos2 + 1000000);
Sonido;
Delay(3000);
Halt(1);
end
else
end;

{ Escritura de las preguntas en pantalla, lo más dificil de hacer .... }

Function Regs(NomF : String)   : Longint;
var
    f : File of byte ;
Begin
     Assign(F,NomF);
     Reset(F);
     Regs := Filesize(F) div Sizeof(Pregunta);
     Close(F);
end;


Procedure EscribePregunta;
Begin
     if Colorpregunta = blue then
     Ficherodat := 'Geograf.dat'
     else

     {PARA UNA PREGUNTA ROSA}
     if Colorpregunta = magenta then
     Ficherodat := 'Espec.dat'
     else

     {PARA UNA PREGUNTA MARRON}
     if Colorpregunta = red then
     Ficherodat := 'Liter.dat'
     else

     {PARA UNA PREGUNTA VERDE}
     if Colorpregunta = green then
     Ficherodat := 'Natur.dat'
     else

     {PARA UNA PREGUNTA NARANJA}
     if Colorpregunta = brown then
     Ficherodat := 'Depor.dat'

     else
     Begin
     Writeln(' Socket Error ');
   {  0: Ficherodat := 'Depor.dat';
     1: Ficherodat := 'Espec.dat';
     2: Ficherodat := 'Geograf.dat';
     3: Ficherodat := 'Liter.dat';
     4: Ficherodat := 'Natur.dat';
    }
end;
Assign(FichPregunta,Ficherodat);
Reset(FichPregunta);
{ CORREGIDO: Random(N) ya devuelve de 0 a N-1. Al restar 1 nunca salía la
  última pregunta de cada categoría. }
{NumPregunta := Random(Regs(FicheroDat) - 1);}
NumPregunta := Random(Regs(FicheroDat));
Seek(FichPregunta,NumPregunta);
Read(FichPregunta,Pregunta);

{aqui se escribe la pregunta}

SetTextStyle(DefaultFont, HorizDir, 1);

OutTextXY(138, 170, Pregunta.Enunciado);
{Writeln(Pregunta.Enunciado);}

OutTextXY(150, 210, Pregunta.Respuesta[1]);
{Writeln(Pregunta.Respuesta[1]);}

OutTextXY(150, 260, Pregunta.Respuesta[2]);
{Writeln(Pregunta.Respuesta[2]);}

OutTextXY(150, 310, Pregunta.Respuesta[3]);
{Writeln(Pregunta.Respuesta[3]);}

Barratiempo;

if tiempo < 519 {esta dentro de tiempo} then
begin
   if nrespuesta = Pregunta.Resultado then
      begin
      Rcorrecta;
      Kesito;
      end
      else rfallida;
   end
else rfallida;
Close(fichpregunta);
end;


Procedure Tablero1;
begin
Borrapantalla;
Jugador := 1;
BarraVertical(Darkgray);
Setcolor(Black);
SetTextStyle(SmallFont, HorizDir, 7);
OutTextXY(10, 10, 'JUGADOR 1');
OutTextXY(10, 100, 'JUGADOR 2');
OutTextXY(10, 275, 'COLOR');
BarraHorizontal(Green);
Setcolor(White);
SetTextStyle(DefaultFont, HorizDir, 1);
OutTextXY(130, 450, ' TURNO DEL JUGADOR 1 ');
Cuadro1;
Cuadro2;
Ponekesitos1;
Ponekesitos2;
SeleccionaColor;
{LUGAR DONSE SE PONE LA PREGUNTA Y POSIBLES RESPUESTAS EN LA PANTALLA}
BarraPregunta;
EscribePregunta;
Compruebankesos1;
end;

Procedure Tablero2;
begin
Borrapantalla;
Jugador := 2;
BarraVertical(Darkgray);
Setcolor(Black);
SetTextStyle(SmallFont, HorizDir, 7);
OutTextXY(10, 10, 'JUGADOR 1');
OutTextXY(10, 100, 'JUGADOR 2');
OutTextXY(10, 275, 'COLOR');
BarraHorizontal(Green);
SetTextStyle(DefaultFont, HorizDir, 1);
Setcolor(white);
OutTextXY(130, 450, ' TURNO DEL JUGADOR 2 ');
Cuadro1;
Cuadro2;
Ponekesitos1;
Ponekesitos2;
SeleccionaColor;
{LUGAR DONDE SE PONE LA PREGUNTA Y POSIBLES RESPUESTAS EN LA PANTALLA}
BarraPregunta;
EscribePregunta;
Compruebankesos2;
end;


BEGIN
{ Clrscr;
 Writeln(' Efectos utilizados en un programa de tipo Trivial ');
 Delay(4500);
 {ENTRADA EN MODO GRAFICO}
 Gd := Detect;
 InitGraph(Gd, Gm, ' ');
 if GraphResult <> grOk then
    Halt(1);
 {PRESENTACION DEL PROGRAMA}
espiral;
creditos;
barridovertical(Black);
 {FIN DE LA PRESENTACION}
Repeat
init_mouse;
Tablero1;
Tablero2;
{ CORREGIDO: "or" se evalúa antes que "=", y entre números opera bit a bit.
  La partida se cortaba sin ganador con 4 quesitos de un jugador y 1 del otro,
  porque (4 or 1) = 5. }
{Until NKesos1 or NKesos2 = 5;}
Until (NKesos1 = 5) or (NKesos2 = 5);
Closegraph;
END.