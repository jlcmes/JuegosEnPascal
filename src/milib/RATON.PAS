{***************************************************************************
  RATON.PAS - Manejo del ratón mediante el controlador de DOS (INT 33h)

  Recreación de la unidad RATON original (perdida), deducida del uso que
  hace de ella TRIBIAL2.PAS.

  Uso habitual:
     Init_Mouse;  SetMouseArea(...);  Show_Mouse;
     repeat  Mouse_Check;  ...  until Mouse.Button <> 0;
     Hide_Mouse;

  Si no hay controlador, ninguna rutina hace nada y Mouse.Button vale
  siempre 0, así que el programa se puede seguir usando con el teclado.

  Coordenadas: en VGA 640x480 coinciden con los píxeles de Graph. En modo
  texto de 80 columnas hay que dividirlas entre 8 para obtener la celda.

  Compilador: Turbo Pascal 7.0 (modo real). Codificación: CP850.
 ***************************************************************************}
unit Raton;

interface

const
  { Valores de Mouse.Button. Con los dos botones pulsados se suman (3). }
  BotonNinguno   = 0;
  BotonIzquierdo = 1;
  BotonDerecho   = 2;

type
  TMouse = record
    Button    : Word;      { Botones pulsados en la última consulta }
    X, Y      : Integer;   { Posición en la última consulta }
    Instalado : Boolean;   { True si se ha encontrado el controlador }
  end;

var
  Mouse : TMouse;          { Lo actualiza Mouse_Check }

{ Reinicia el ratón: puntero oculto, centrado y sin límites de zona.
  La unidad ya la llama al arrancar; se puede repetir cuando haga falta. }
procedure Init_Mouse;

{ Lee la posición y los botones y los guarda en la variable Mouse. }
procedure Mouse_Check;

{ Muestran y ocultan el puntero. El controlador lleva la cuenta: cada
  Show_Mouse debe emparejarse con un solo Hide_Mouse. }
procedure Show_Mouse;
procedure Hide_Mouse;

{ Limita el puntero al rectángulo de esquinas (X1, Y1) y (X2, Y2). }
procedure SetMouseArea(X1, Y1, X2, Y2 : Integer);

implementation

uses Dos;

const
  INT_RATON = $33;

  { Funciones de la INT 33h (registro AX) }
  FN_REINICIAR  = $00;
  FN_MOSTRAR    = $01;
  FN_OCULTAR    = $02;
  FN_ESTADO     = $03;
  FN_LIMITES_X  = $07;
  FN_LIMITES_Y  = $08;

{ Llama al controlador con AX = Funcion, CX = ValorCX y DX = ValorDX. }
procedure Llamar(Funcion, ValorCX, ValorDX : Word; var Regs : Registers);
begin
  FillChar(Regs, SizeOf(Regs), 0);
  Regs.AX := Funcion;
  Regs.CX := ValorCX;
  Regs.DX := ValorDX;
  Intr(INT_RATON, Regs);
end;

procedure Init_Mouse;
var
  Regs   : Registers;
  Vector : Pointer;
begin
  FillChar(Mouse, SizeOf(Mouse), 0);
  { En versiones antiguas de DOS el vector vale nil si no hay controlador,
    y llamar a la interrupción colgaría el equipo. }
  GetIntVec(INT_RATON, Vector);
  if Vector <> nil then
  begin
    Llamar(FN_REINICIAR, 0, 0, Regs);
    Mouse.Instalado := Regs.AX <> 0;
  end;
end;

procedure Mouse_Check;
var
  Regs : Registers;
begin
  if Mouse.Instalado then
  begin
    Llamar(FN_ESTADO, 0, 0, Regs);
    Mouse.Button := Regs.BX;
    Mouse.X := Regs.CX;
    Mouse.Y := Regs.DX;
  end;
end;

procedure Show_Mouse;
var
  Regs : Registers;
begin
  if Mouse.Instalado then Llamar(FN_MOSTRAR, 0, 0, Regs);
end;

procedure Hide_Mouse;
var
  Regs : Registers;
begin
  if Mouse.Instalado then Llamar(FN_OCULTAR, 0, 0, Regs);
end;

procedure SetMouseArea(X1, Y1, X2, Y2 : Integer);
var
  Regs : Registers;
begin
  if Mouse.Instalado then
  begin
    Llamar(FN_LIMITES_X, X1, X2, Regs);
    Llamar(FN_LIMITES_Y, Y1, Y2, Regs);
  end;
end;

begin
  { TRIBIAL2 consulta el ratón en la presentación, antes de llamar a
    Init_Mouse, así que la unidad se inicializa sola. }
  Init_Mouse;
end.
