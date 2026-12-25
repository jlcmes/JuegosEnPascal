program cruce;

uses crt, graph;

var
   Gd, Gm: Integer;
   trozocalle, coche1, coche2 : pointer;
   size : word;
   repeticiones : byte;

(***    ANTIGUO PROCEDIMIENTO PARA QUITAR EL COCHE 2    ***)

Procedure pillacalle;
begin
 Size := ImageSize(1, 175, 75, 229);
 GetMem(trozocalle, Size);           { Localizar memoria en el heap }
 GetImage(1, 175, 75, 229, trozocalle^);
end;

Procedure coche2seva;
begin
 PutImage(1, 175, trozocalle^, NormalPut);
end;


{Procedure coche2seva;
begin
 setfillstyle(1, darkgray);

end;}

Procedure ruidosemaforo;
begin
 Sound(130);
 Delay(600);
 Nosound;
 Delay(250);
 Sound(130);
 Delay(600);
 Nosound;
 Delay(250);
 Sound(130);
 Delay(600);
 Nosound;
 Delay(250);
end;

Procedure semaforos;
begin
setfillstyle(1, lightgreen);
setcolor(lightgreen);

rectangle(405,325,420,340);{sema1,abajoderecha}
rectangle(219,140,234,155);{sema3,arribaizquierda}
floodfill(406,326, getcolor);{sema1,abajoderecha,        sur}
floodfill(220,141, getcolor);{sema3,arribaizquierda      norte}

setfillstyle(1, red);
setcolor(red);

rectangle(405,140,420,155);{sema2,arribaderecha}
rectangle(219,325,234,340);{sema4,abajoizquierda}
floodfill(406,141, getcolor);{sema2,arribaderecha        este}
floodfill(220,326, getcolor);{sema4,abajoizquierda       oeste}
end;

Procedure semaforo2;
begin
setfillstyle(1, red);
setcolor(red);

rectangle(405,325,420,340);{sema1,abajoderecha}
rectangle(219,140,234,155);{sema3,arribaizquierda}
floodfill(406,326, getcolor);{sema1,abajoderecha,        sur}
floodfill(220,141, getcolor);{sema3,arribaizquierda      norte}

setfillstyle(1, lightgreen);
setcolor(lightgreen);

rectangle(405,140,420,155);{sema2,arribaderecha}
rectangle(219,325,234,340);{sema4,abajoizquierda}
floodfill(406,141, getcolor);{sema2,arribaderecha        este}
floodfill(220,326, getcolor);{sema4,abajoizquierda       oeste}
end;

(***
setfillstyle(3, lightgreen);

floodfill(406,326, getcolor);{sema1,abajoderecha,        sur}
floodfill(220,141, getcolor);{sema3,arribaizquierda      norte}

setfillstyle(3, red);

floodfill(406,141, getcolor);{sema2,arribaderecha        este}
floodfill(220,326, getcolor);{sema4,abajoizquierda       oeste}
end;
***)

Procedure cochen1;
begin
 Size := ImageSize(17, 15, 58, 82);
 GetMem(coche1, Size);           { Localizar memoria en el heap }
 GetImage(17, 15, 58, 82, coche1^);
 PutImage(260, 0, coche1^, NormalPut);
end;

Procedure cochen2;
begin
 Size := ImageSize(100, 25, 160, 70);
 GetMem(coche2, Size);           { Localizar memoria en el heap }
 GetImage(95, 21, 165, 75, coche2^);
 PutImage(565, 175, coche2^, NormalPut);
end;

(***    MOVIMIENTO UNIFORME     ***)

Procedure SOLOmuevecoche1;
var
 y : integer;
begin
 y := 90;
 repeat
 y := y+1;
 PutImage(260, y, coche1^, NormalPut);
{ Delay(3);}
 Sound(220-y);
 until y = 481;
 Nosound;
end;

Procedure SOLOmuevecoche2;
var
 x : integer;
begin
 x := 160;
 repeat
 x := x+1;
 PutImage(565-x, 175, coche2^, NormalPut);
{ Delay(3);}
 Sound(220-x);
 until x = 565;
 Nosound;
end;

(***    MOVIMIENTO ACELERADO    ***)

Procedure aceleracoche1;
var
 y : integer;
 velocity : byte;
begin
 y := 90; {desde la posicion del semaforo 90}
 velocity := 0;
 repeat
 y := y+1;
 velocity := velocity+1;
 PutImage(260, y, coche1^, NormalPut);
 Delay(50 - velocity);
{ Delay(3);}
 Sound(170+velocity);
 until y = 140; {hasta la posición final + 50}
end;

Procedure muevecoche1;
var
 y : integer;
begin
 y := 140; {posicion final de aceleracoche1}
 repeat
 y := y+1;
 PutImage(260, y, coche1^, NormalPut);
{ Delay(3);}
 until y = 481;
 Nosound;
end;

Procedure aceleracoche2;
var
 x : integer;
 velocity : byte;
begin
 x := 160; {desde la posicion del semaforo 160}
 velocity := 0;
 repeat
 x := x+1;
 velocity := velocity+1;
 PutImage(565-x, 175, coche2^, NormalPut);
 Delay(50 - velocity);
{ Delay(3);}
 Sound(170+velocity);
 until x = 210; {hasta la posición final + 50}
end;

Procedure muevecoche2;
var
 x : integer;
begin
 x := 210;
 repeat
 x := x+1;
 PutImage(565-x, 175, coche2^, NormalPut);
{ Delay(3);}
 until x = 565;
 Nosound;
end;

Procedure muevelosdoscoches;
var
 i, x, y : integer;
 semafo : byte;
begin
 i := 0;
 x := 0;
 y := 0;

 repeat
 x := x+1;
 PutImage(565-x, 175, coche2^, NormalPut);
 Sound(220);
 until x = 70;

 repeat
 y := y+1;
 PutImage(260, y, coche1^, NormalPut);
{ Delay(3);}
 x := x+1;
 PutImage(565-x, 175, coche2^, NormalPut);
{ Delay(3);}
 Sound(220-x);
 until x = 160;

 randomize;
 semafo := random(2)+1;
 if semafo = 1 then
 {lo que ocurre si le toca pasar al coche rojo}
 begin
{ aceleracoche1;}
 semaforos;
 SOLOmuevecoche1;    {un procedimiento que lo mueva sin acelerar}
 Delay(3000);
 Ruidosemaforo;
 semaforo2;
 aceleracoche2;
 muevecoche2;
 coche2seva;
 end
 else
 {lo que ocurre si le toca pasar al coche azul (2)}
 begin
 semaforo2;
{ aceleracoche2;}
 SOLOmuevecoche2;    {un procedimiento que lo mueva sin acelerar}
 coche2seva;
 Delay(3000);
 Ruidosemaforo;
 semaforos;
 aceleracoche1;
 muevecoche1;
 end;
end;

Begin
Clrscr;
Writeln;
Writeln('    CHOKA-KOCHES EDICION 2.0 DELUS    ');
Writeln;
Writeln('    Realizado por:');
Writeln;
Writeln('    Jose Luis Cebrián');
Writeln('    Antonio Preciado ');
Writeln('    Antonio Lopez    ');
Writeln;
Writeln;
Writeln('    PURSA KUARKIER TECLA PA EMPEZAR');
Readln;

     Gd := Detect;
InitGraph(Gd,Gm,' ');
If Graphresult  <> grOk then
   Halt(1);

       Line(0, 165, 245, 165);
       Line(245, 0, 245, 165);
       Line(0, 315, 245, 315);
       Line(245, 315, 245, 480);
       Line(395, 0, 395, 165);
       Line(395, 165, 640, 165);
       Line(395, 315, 640, 315);
       Line(395, 315, 395, 480);

       {lineas principales centrales}
       SetLineStyle(3, 5, 3);

       Line(320, 0, 320, 480);
       Line(0,240,640,240);

       {coloreado del cesped}
       setfillstyle(1, green);
       floodfill(25,25, getcolor);
       floodfill(610,50, getcolor);
       floodfill(125,410, getcolor);
       floodfill(610,320, getcolor);

       setfillstyle(1, darkGray);
       floodfill(260,10,getcolor);

       {creación del parking}
       Bar(10,10,200,90);
       Rectangle(8,8,200,90);

(**** {esto a renovar}
Setcolor(white);
Line(320,165,245,165);
Line(245,315,245,240);
Line(320,315,395,315);
Line(395,240,395,165);
{hasta aqui a renovar} ****)

{para tapar las lineas centrales}
Setcolor(darkgray);
SetlineStyle(0, 0, 3);
Line(320,165,320,315);
Line(245,240,395,240);

{semasforos}
Rectangle(405,325,420,340);{sema1,abajoderecha}
Rectangle(405,140,420,155);{sema2,arribaderecha}
Rectangle(219,140,234,155);{sema3,arribaizquierda}
Rectangle(219,325,234,340);{sema4,abajoizquierda}
semaforos;
pillacalle;

(*********** CREACION DE LOS COCHES EN ZONA RESERVADA **************)
{creacion del coche vertical}
{17,20,58,80}
Setcolor(black);
rectangle(17,25,58,35); {ruedas}
rectangle(17,55,58,65);

Setcolor(yellow);          {cuerpo del coche}
rectangle(20,20,55,80);
bar(20,20,55,80);
floodfill(22,27, getcolor);

bar(20,20,55,80);
setfillstyle(1, red);
floodfill(22,22,getcolor);
setcolor(cyan);
rectangle(25,30,50,65);
setfillstyle(2, cyan);
floodfill(27, 32, getcolor);
{setfillstyle(1, blue);
setcolor(blue);
bar(30, 115, 210, 115);
setcolor(White);
SetTextStyle(sansserifFont, HorizDir, 4);
OutTextXY(30, 115, 'PARKINJ');

      (******)
{creación de coche horizontal}
Setcolor(black);
rectangle(120,22,127,73);{ruedas}
rectangle(147,22,155,73);

Setcolor(yellow);         {cuerpo del coche}
rectangle(100,25,160,70);
setfillstyle(1, blue);
floodfill(102,27, getcolor);
bar(100,25,160,70);
   {cristal}
setcolor(cyan);
rectangle(120,30,150,65);
setfillstyle(2, cyan);
floodfill(122,32, getcolor);

(***** HACER MOÑIGOTE BORRACHO EN LA CALZADA *****)
{setcolor(white);
setfillstyle(1, white);
circle(281, 200, 10);
circle(281, 220, 12);
line(276, 230, 270, 242);
line(288, 230, 295, 242);
floodfill(282, 201, getcolor);
floodfill(282, 221, getcolor);
line(261, 220, 300, 220);


(************ PILLAR LOS COCHES DE MODELO ******************)
{ver procedimientos coche1 y 2}
cochen1;
cochen2;
delay(200);
repeticiones := 0;
{muevecoche1;
muevecoche2;
{final del programa}
repeat
muevelosdoscoches;
repeticiones := repeticiones + 1;
until repeticiones = 3;
 Delay(1500);
 CloseGraph;
 Clrscr;
Writeln;
Writeln('    CHOKA-KOCHES EDICION 2.0 DELUS    ');
Writeln;
Writeln('    Realizado por:');
Writeln;
Writeln('    Jose Luis Cebrián');
Writeln('    Antonio Preciado ');
Writeln('    Antonio Lopez    ');
Writeln;
end.
